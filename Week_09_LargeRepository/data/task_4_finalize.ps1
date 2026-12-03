$ErrorActionPreference = 'Stop'
$artifactRoot = 'data/task_4_artifacts'
$firstSnapshot = Get-Content "$artifactRoot/Q1-start.json" -Raw | ConvertFrom-Json
$calls = @{}
$outputs = @{}
$originalPrompt = $null
$stream = [IO.File]::Open($firstSnapshot.session_file, [IO.FileMode]::Open, [IO.FileAccess]::Read, ([IO.FileShare]::ReadWrite -bor [IO.FileShare]::Delete))
$reader = [IO.StreamReader]::new($stream)
try {
    while ($null -ne ($line = $reader.ReadLine())) {
        $item = $line | ConvertFrom-Json
        if ($item.type -eq 'event_msg' -and $item.payload.type -eq 'user_message' -and $item.payload.message -match '^# Task 4') {
            $originalPrompt = $item.payload.message
        }
        if ($item.type -eq 'response_item' -and $item.payload.type -eq 'custom_tool_call' -and $item.payload.name -eq 'exec') {
            $shellCommands = @()
            foreach ($match in [regex]::Matches($item.payload.input, '(?:"cmd"|cmd)\s*:\s*("(?:\\.|[^"\\])*")')) {
                $shellCommands += ($match.Groups[1].Value | ConvertFrom-Json)
            }
            $searches = @()
            foreach ($shellCommand in $shellCommands) {
                foreach ($match in [regex]::Matches($shellCommand, "Invoke-Task4Search (Q[1-4]) '([^']*)'")) {
                    $searches += [pscustomobject][ordered]@{question_id=$match.Groups[1].Value; command=$match.Groups[2].Value; tool_call_id=$item.payload.call_id; tool_call_timestamp=$item.timestamp; command_index_in_tool_call=$searches.Count}
                }
            }
            if ($searches.Count) { $calls[$item.payload.call_id] = $searches }
        }
        if ($item.type -eq 'response_item' -and $item.payload.type -eq 'custom_tool_call_output' -and $calls.ContainsKey($item.payload.call_id)) {
            $texts = @()
            foreach ($block in $item.payload.output) {
                if ($block.type -in @('text','input_text')) {
                    try {
                        $decoded = $block.text | ConvertFrom-Json
                        if ($decoded.output -is [string]) { $texts += $decoded.output } else { $texts += $block.text }
                    } catch { $texts += $block.text }
                }
            }
            $outputs[$item.payload.call_id] = $texts -join "`n"
        }
    }
} finally { $reader.Dispose() }
if (-not $originalPrompt) { throw 'Original Task 4 prompt not found in current session.' }
$originalPrompt | Set-Content "$artifactRoot/original-prompt.txt" -Encoding UTF8
$records = @()
$boundaries = @()
$allGuides = [Collections.Generic.HashSet[string]]::new()
$fields = @('input_tokens','cached_input_tokens','cache_write_input_tokens','output_tokens','reasoning_output_tokens','total_tokens')
$csv = @(Import-Csv 'data/questions.csv')
foreach ($number in 1..4) {
    $id = "Q$number"
    $answer = Get-Content "$artifactRoot/$id-answer.json" -Raw | ConvertFrom-Json
    $start = Get-Content "$artifactRoot/$id-start.json" -Raw | ConvertFrom-Json
    $end = Get-Content "$artifactRoot/$id-end.json" -Raw | ConvertFrom-Json
    $searches = @($calls.Values | ForEach-Object { foreach ($search in $_) { if ($search.question_id -eq $id) { $search } } } | Sort-Object tool_call_timestamp,command_index_in_tool_call)
    if (-not $searches.Count) { throw "No search commands recovered for $id" }
    $guides = [Collections.Generic.HashSet[string]]::new()
    foreach ($search in $searches) {
        if (-not $outputs.ContainsKey($search.tool_call_id)) { throw 'Search call output missing.' }
        $text = $outputs[$search.tool_call_id]
        foreach ($match in [regex]::Matches($text, '(?m)^data/dragon-rider[/\\][^\r\n]*?AGENTS\.md(?=[:\-]\d)')) {
            [void]$guides.Add($match.Value.Substring(18).Replace('\','/'))
        }
        foreach ($match in [regex]::Matches($search.command, 'data/dragon-rider[/\\][^\s"'']*AGENTS\.md')) {
            $path = $match.Value.Substring(18).Replace('\','/')
            if (Test-Path -LiteralPath "data/dragon-rider/$path") { [void]$guides.Add($path) }
        }
    }
    foreach ($guide in $guides) { [void]$allGuides.Add($guide) }
    $delta = [ordered]@{}
    foreach ($field in $fields) {
        $value = [long]$end.latest_usage_record.cumulative.$field - [long]$start.latest_usage_record.cumulative.$field
        if ($value -lt 0) { throw 'Negative token delta.' }
        $delta[$field] = $value
        $answer | Add-Member -NotePropertyName $field -NotePropertyValue $value
    }
    if ($delta.total_tokens -ne ($delta.input_tokens + $delta.output_tokens)) { throw 'Token arithmetic mismatch.' }
    foreach ($snapshot in @($start,$end)) {
        if (-not $snapshot.last_tool_call_accounted_for -or -not $snapshot.cumulative_counters_monotonic -or $snapshot.skipped_invalid_json_lines -ne 0 -or $snapshot.latest_usage_record.thread_id -ne $env:CODEX_THREAD_ID) { throw 'Unreliable usage boundary.' }
    }
    $originalQuestion = ($csv[$number-1].PSObject.Properties | Select-Object -First 1).Value
    $answer | Add-Member -NotePropertyName original_question -NotePropertyValue $originalQuestion
    $answer | Add-Member -NotePropertyName source_files -NotePropertyValue @($answer.evidence.path | Sort-Object -Unique)
    $answer | Add-Member -NotePropertyName search_commands -NotePropertyValue @($searches.command)
    $answer | Add-Member -NotePropertyName search_command_count -NotePropertyValue $searches.Count
    $guideList = @($guides | Sort-Object)
    $answer | Add-Member -NotePropertyName agents_md_consulted -NotePropertyValue $guideList
    $answer | Add-Member -NotePropertyName agents_md_files_consulted -NotePropertyValue $guideList
    $answer | Add-Member -NotePropertyName agents_md_files_consulted_count -NotePropertyValue $guideList.Count
    $answer | Add-Member -NotePropertyName inference_time_seconds -NotePropertyValue $null
    $answer.limitations += 'Counts measure API workflow usage including repeated retained conversation inputs and cached input; they are not question/answer text lengths. Wall time includes tools and orchestration. Exact model-only inference duration is unavailable.'
    $answer | Add-Member -NotePropertyName measurement_boundaries -NotePropertyValue ([ordered]@{start_snapshot_file="$artifactRoot/$id-start.json";end_snapshot_file="$artifactRoot/$id-end.json";start_cumulative=$start.latest_usage_record.cumulative;end_cumulative=$end.latest_usage_record.cumulative;api_usage_records_in_interval=$end.usage_record_count-$start.usage_record_count})
    $boundaries += [ordered]@{question_id=$id;start=$start;end=$end;delta=$delta;api_usage_records_in_interval=$end.usage_record_count-$start.usage_record_count}
    ConvertTo-Json -InputObject $searches -Depth 10 | Set-Content "$artifactRoot/$id-recovered-searches.json" -Encoding UTF8
    $records += $answer
}
$beforeBytes = [IO.File]::ReadAllBytes((Join-Path $PWD "$artifactRoot/results-before.json"))
$beforeText = [Text.Encoding]::UTF8.GetString($beforeBytes).TrimStart([char]0xfeff)
$prior = $beforeText | ConvertFrom-Json
$baseline = Get-Content "$artifactRoot/baseline.json" -Raw | ConvertFrom-Json
$guidePaths = @(rg --files --hidden -g AGENTS.md data/dragon-rider)
if ($guidePaths.Count -ne $baseline.agents_md_count) { throw 'AGENTS.md file count changed.' }
foreach ($entry in $baseline.agents_md) {
    if ((Get-FileHash -LiteralPath $entry.path).Hash.ToLower() -ne $entry.sha256) { throw "Guide changed: $($entry.path)" }
}
if ((Get-FileHash 'data/questions.csv').Hash.ToLower() -ne $baseline.questions_csv_sha256) { throw 'Questions changed.' }
if ((Get-FileHash 'data/task_2_measurements.ps1').Hash.ToLower() -ne $baseline.extractor_sha256) { throw 'Extractor changed.' }
$runtimeModel = $firstSnapshot.turn_models[-1]
foreach ($task in @('task_2','task_3')) {
    if ($prior.$task.model.model_id -ne $runtimeModel.model -or $prior.$task.model.reasoning_effort -ne $runtimeModel.effort) { throw 'Model/effort mismatch.' }
}
$total = [ordered]@{}
foreach ($field in $fields) { $total[$field] = [long](($records | Measure-Object -Property $field -Sum).Sum) }
$total.execution_time_seconds = ($records | Measure-Object execution_time_seconds -Sum).Sum
$total.search_commands = ($records | Measure-Object search_command_count -Sum).Sum
$sourceHashes = [ordered]@{}
foreach ($path in @($records.source_files | Sort-Object -Unique)) {
    $sourceHashes[$path] = (Get-FileHash -LiteralPath "data/dragon-rider/$path").Hash.ToLower()
}
$guideCoverage = $prior.task_3.agents_md
$task4 = [ordered]@{
    name='Grep-Based Repository Question Answering'; status='completed'; method='grep_based_retrieval'; original_prompt=$originalPrompt
    model=[ordered]@{assistant='Codex';model_family='GPT-6';model_id=$runtimeModel.model;reasoning_effort=$runtimeModel.effort;model_information_source='Current-session turn_context, checked against Task 2 and Task 3 model metadata without reading earlier answers.';temperature=$null;seed=$null}
    session=[ordered]@{session_id=$env:CODEX_THREAD_ID;session_file=$firstSnapshot.session_file;model_provider=$firstSnapshot.session_metadata.model_provider;codex_cli_version=$firstSnapshot.session_metadata.cli_version;turn_model_metadata=$firstSnapshot.turn_models;new_session_verified=($env:CODEX_THREAD_ID -ne $prior.task_3.session.session_id -and $env:CODEX_THREAD_ID -ne $prior.task_2.measurement_method.session_log.session_id)}
    inputs=[ordered]@{questions_csv='data/questions.csv';repository='data/dragon-rider';path_base='Paths relative to AI4SE_Labs_2026/Week_09_LargeRepository; evidence, source_files and consulted guides relative to data/dragon-rider. Search commands use their recorded task-root working directory.';question_id_assignment='Q1-Q4 in original CSV record order, one-based.';original_question_preservation='CSV field content copied verbatim including original HTML and whitespace.'}
    agents_md=[ordered]@{number_of_files=$baseline.agents_md_count;directory_count=$guideCoverage.directory_count;directories_with_agents_md=$guideCoverage.directories_with_agents_md;directory_coverage_percentage=$guideCoverage.directory_coverage_percentage;coverage_definition='Directory coverage inherited from Task 3 coverage metadata only; Task 4 counted and hashed all 552 existing AGENTS.md files using an AGENTS-only path inventory, without enumerating general source paths.';generation_performed_in_this_session=$false;generation_costs_included=$false;unique_files_consulted=$allGuides.Count;consulted_percentage_of_guides=[Math]::Round(100*$allGuides.Count/$baseline.agents_md_count,4);files_consulted=@($allGuides | Sort-Object);consultation_definition='Guides whose matching/context lines appeared in recorded search output, plus explicitly named existing guide files searched. Recursive scopes may test other guides without displaying matches; these are not counted as consulted.'}
    measurement_method=[ordered]@{
        token_usage='Actual local JSONL token_usage_record payload.thread_token_usage cumulative differences, using the unchanged Task 2 extractor. No estimates or tool-output token counts substituted.'
        counter_selection='Each start/end snapshot verifies monotonic counters, zero invalid lines, correct thread ID and flushed usage at/after the latest tool-call timestamp. event_msg/token_count may lag and is retained for audit only.'
        token_scope='The start-snapshot completion is in the baseline and excluded; the end-snapshot completion including answer recording is included. Each delta includes intervening API completions and their retained conversation input, reasoning and tool code. Setup, gaps, final persistence/validation and final user summary are outside the deltas. Initial search-command generation shares the start completion and is excluded; consuming its results is included.'
        cache_and_reasoning='Cached input is included in input_tokens, and reasoning output is included in output_tokens. Do not add these subsets again. Total verified as input plus output. Cache-write counter also retained.'
        execution_time='Same Task 1-3 methodology: JavaScript Date.now() saved at the beginning of each question phase and at the beginning of the call recording its prepared answer; difference divided by 1000, with UTC timestamps. Start extraction, source searches, model reasoning/drafting, commentary and dispatch/tool latency inside the interval are included. End extraction occurs after the timer stops.'
        inference_time='All inference_time_seconds values null: usage records expose no per-response model-only duration. Wall time, usage timestamp differences and task_complete whole-turn duration are not substituted.'
        execution_order=@('Q1','Q2','Q3','Q4');counter_boundaries=$boundaries;session_log=[ordered]@{session_file=$firstSnapshot.session_file;session_id=$env:CODEX_THREAD_ID;usage_record_path='payload.thread_token_usage';extractor_script='data/task_2_measurements.ps1';extractor_script_sha256=$baseline.extractor_sha256;execution_note='System policy blocks direct .ps1 invocation; identical extractor body executed as an inline ScriptBlock, as in previous tasks. No execution policy was changed.';extraction_privacy='Logs streamed locally; no prior answer texts or reasoning were emitted. Own Task 4 prompt and search-call arguments were recovered for audit.'}
        limitations=@('Q1-Q4 are separate sequential measurement intervals in one fresh session, not four fresh-context trials. Earlier Task 4 context and setup increase later input costs.', 'Initial setup mistakenly searched AGENTS.md from the workspace instead of the task root and emitted excessive, truncated guide text. This violated the requested targeted setup scope; it is outside all question intervals but its retained context contributes to workflow input. Earlier source-file/hash metadata was also printed during schema inspection; earlier answer/evidence claim texts and reference answers were never printed or read.', 'Some question search output exceeded tool caps. Decisive evidence was retrieved through narrower follow-up queries. Full original tool command strings, including failed queries, are recorded.', 'The initial PowerShell search accumulator retained only the latest record across invocations. Complete ordered command lists were recovered from this current session JSONL exec inputs and matched to recorded tool outputs, without re-executing searches or changing question measurement boundaries.', 'Counters and wall-clock readings are distinct instants; both boundary timestamps are retained. Wall-clock resolution is milliseconds and clock changes/scheduling may affect elapsed time.', 'Common schema/measurement setup, guide inventory/hash verification, final result assembly and validation are outside per-question measurements. Guide generation was not performed.', 'No exact model-only inference duration, temperature or seed is exposed. Source verification was static; no Maven/application/database/browser execution was performed.')
    }
    reproducibility=[ordered]@{questions_csv_sha256=$baseline.questions_csv_sha256;source_file_sha256=$sourceHashes;search_commands_working_directory=$PWD.Path;measurement_helper='data/task_4_measurements.ps1';finalization_helper='data/task_4_finalize.ps1';baseline_file="$artifactRoot/baseline.json";original_results_file_sha256=$baseline.results_sha256;original_prompt_file="$artifactRoot/original-prompt.txt";integrity_verification=[ordered]@{previous_task_prefix_bytes_preserved=$true;previous_task_objects_unchanged=$true;questions_csv_unchanged=$true;all_552_agents_md_unchanged=$true;task_2_extractor_unchanged=$true;source_mutations_performed=$false;scope='Existing JSON bytes before its final root brace retained exactly, previous task objects compared programmatically. Every existing guide hash and guide count verified, CSV and extractor hashes compared. Source files only searched, never modified; final cited-source hashes recorded. No exhaustive original-source traversal or task-start source manifest was performed.'};search_audit='Per-question *-recovered-searches.json lists exact commands, session tool-call IDs and timestamps. Original retained-last search outputs are in *-searches.json; full available execution outputs remain in the current session JSONL.'}
    totals=$total;questions=$records
}
$appendJson = ConvertTo-Json -InputObject $task4 -Depth 40
$lastBrace = $beforeBytes.Length-1
while ($lastBrace -ge 0 -and [char]$beforeBytes[$lastBrace] -match '\s') { $lastBrace-- }
if ($beforeBytes[$lastBrace] -ne 125) { throw 'Existing JSON does not end with root brace.' }
$currentBytes = [IO.File]::ReadAllBytes((Join-Path $PWD 'data/task_results.json'))
if ($currentBytes.Length -lt $lastBrace -or [Convert]::ToBase64String($currentBytes,0,$lastBrace) -ne [Convert]::ToBase64String($beforeBytes,0,$lastBrace)) { throw 'Previous result bytes changed since baseline.' }
$currentObject = [Text.Encoding]::UTF8.GetString($currentBytes).TrimStart([char]0xfeff) | ConvertFrom-Json
if ($currentObject.task_4 -and $currentObject.task_4.session.session_id -ne $env:CODEX_THREAD_ID) { throw 'Existing Task 4 belongs to another session.' }
$suffix = [Text.UTF8Encoding]::new($false).GetBytes(",`r`n  `"task_4`": $appendJson`r`n}`r`n")
$merged = [byte[]]::new($lastBrace + $suffix.Length)
[Array]::Copy($beforeBytes,0,$merged,0,$lastBrace)
[Array]::Copy($suffix,0,$merged,$lastBrace,$suffix.Length)
$candidate = [Text.Encoding]::UTF8.GetString($merged).TrimStart([char]0xfeff) | ConvertFrom-Json
foreach ($key in $prior.PSObject.Properties.Name) {
    if ((ConvertTo-Json -InputObject $prior.$key -Depth 60 -Compress) -cne (ConvertTo-Json -InputObject $candidate.$key -Depth 60 -Compress)) { throw "Previous section changed: $key" }
}
foreach ($question in $candidate.task_4.questions) {
    if ($question.original_question -isnot [string]) { throw 'Question must be a scalar string.' }
    if ($question.original_question -cne ($csv[$question.csv_record_index-1].PSObject.Properties | Select-Object -First 1).Value) { throw 'Original question mismatch.' }
    foreach ($evidence in $question.evidence) { if (-not (Test-Path -LiteralPath "data/dragon-rider/$($evidence.path)")) { throw 'Missing evidence source.' } }
    foreach ($guide in $question.agents_md_consulted) { if (-not (Test-Path -LiteralPath "data/dragon-rider/$guide")) { throw "Missing consulted guide $guide" } }
}
[IO.File]::WriteAllBytes((Join-Path $PWD 'data/task_results.json'),$merged)
$validated = Get-Content 'data/task_results.json' -Raw | ConvertFrom-Json
[ordered]@{json_valid=$true;previous_sections_unchanged=$true;guides_unchanged=$true;agents_consulted=$allGuides.Count;totals=$total;questions=@($validated.task_4.questions | Select-Object question_id,input_tokens,cached_input_tokens,output_tokens,reasoning_output_tokens,total_tokens,execution_time_seconds,search_command_count,agents_md_files_consulted_count)} | ConvertTo-Json -Depth 8 | Tee-Object -FilePath "$artifactRoot/validation.json"
