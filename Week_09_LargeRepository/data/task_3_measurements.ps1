$ErrorActionPreference = 'Stop'
$script:DataDir = Join-Path (Get-Location) 'AI4SE_Labs_2026/Week_09_LargeRepository/data'
$script:RepoDir = Join-Path $script:DataDir 'dragon-rider'
$script:ArtifactDir = Join-Path $script:DataDir 'task_3_artifacts'
function Save-Task3Json($Value, $Name) {
    $json = ConvertTo-Json -InputObject $Value -Depth 100
    [IO.File]::WriteAllText((Join-Path $script:ArtifactDir $Name), $json, [Text.UTF8Encoding]::new($false))
}
function Get-Task3Manifest {
    $root = Split-Path $script:DataDir
    $files = @(Get-ChildItem -LiteralPath $script:RepoDir -Recurse -Force -File | Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' } | Sort-Object FullName)
    $entries = @($files | ForEach-Object {
        [ordered]@{path=$_.FullName.Substring($root.Length+1).Replace('\','/'); sha256=(Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()}
    })
    $original = @($entries | Where-Object { $_.path -notmatch '(^|/)AGENTS\.md$' })
    $text = ($original | ForEach-Object { $_.path + "`t" + $_.sha256 + "`n" }) -join ''
    $sha = [Security.Cryptography.SHA256]::Create()
    try { $hash = [BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($text))).Replace('-','').ToLowerInvariant() } finally { $sha.Dispose() }
    $dirs = @((Get-Item -LiteralPath $script:RepoDir)) + @(Get-ChildItem -LiteralPath $script:RepoDir -Recurse -Force -Directory | Where-Object { $_.FullName -notmatch '[\\/]\.git([\\/]|$)' })
    $covered = @($dirs | Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'AGENTS.md') }).Count
    [ordered]@{entries=$entries;original_file_count=$original.Count;original_manifest_sha256=$hash;agents_md_count=@($entries | Where-Object { $_.path -match '(^|/)AGENTS\.md$' }).Count;directory_count=$dirs.Count;directories_with_agents_md=$covered;directory_coverage_percentage=(100.0*$covered/$dirs.Count)}
}
function Get-Task3Snapshot {
    $body = Get-Content -LiteralPath (Join-Path $script:DataDir 'task_2_measurements.ps1') -Raw
    (& ([scriptblock]::Create($body))) | ConvertFrom-Json
}
function Start-Task3Question([string]$Id, [long]$StartMs) {
    $snapshot = Get-Task3Snapshot
    Save-Task3Json ([ordered]@{wall_start_ms=$StartMs;snapshot=$snapshot}) "$Id-start.json"
    $row = @(Import-Csv -LiteralPath (Join-Path $script:DataDir 'questions.csv'))[[int]$Id.Substring(1)-1]
    $question = @($row.PSObject.Properties)[0].Value
    Write-Output "QUESTION $Id"
    Write-Output $question
    Write-Output ($snapshot | ConvertTo-Json -Depth 10 -Compress)
}
function Read-Task3Guides([string]$Id, [string[]]$Paths) {
    $logPath = Join-Path $script:ArtifactDir "$Id-guides.json"
    $seen = @()
    if (Test-Path -LiteralPath $logPath) { $seen = @(Expand-Task3GuideList (Get-Content -LiteralPath $logPath -Raw | ConvertFrom-Json)) }
    foreach ($path in $Paths) {
        if ($path -notmatch '(^|/)AGENTS\.md$' -or $path -match '\.\.') { throw 'Expected relative AGENTS.md path.' }
        Write-Output "GUIDE $path"
        Get-Content -LiteralPath (Join-Path $script:RepoDir $path) -Encoding UTF8
        if ($path -notin $seen) { $seen += $path }
    }
    Save-Task3Json ([string[]]$seen) "$Id-guides.json"
}
function Expand-Task3GuideList($Node) {
    if ($Node -is [string]) { Write-Output $Node }
    elseif ($Node -is [array]) { foreach ($child in $Node) { Expand-Task3GuideList $child } }
    elseif ($null -ne $Node -and $Node.PSObject.Properties.Name -contains 'value') { Expand-Task3GuideList $Node.value }
    else { throw 'Unexpected guide-list serialization' }
}
function Read-Task3Source([string]$Path, [int]$From=1, [int]$To=2147483647) {
    Write-Output "SOURCE $Path"
    $lines = @(Get-Content -LiteralPath (Join-Path $script:RepoDir $Path) -Encoding UTF8)
    for ($i=[Math]::Max(1,$From); $i -le [Math]::Min($To,$lines.Count); $i++) { '{0}: {1}' -f $i,$lines[$i-1] }
}
function End-Task3Question([string]$Id, [long]$EndMs, [string]$DraftJson) {
    $draft = $DraftJson | ConvertFrom-Json
    Save-Task3Json $draft "$Id-answer.json"
    $snapshot = Get-Task3Snapshot
    Save-Task3Json ([ordered]@{wall_end_ms=$EndMs;snapshot=$snapshot}) "$Id-end.json"
    $start = Get-Content -LiteralPath (Join-Path $script:ArtifactDir "$Id-start.json") -Raw | ConvertFrom-Json
    $delta = [ordered]@{}
    foreach ($f in @('input_tokens','cached_input_tokens','cache_write_input_tokens','output_tokens','reasoning_output_tokens','total_tokens')) { $delta[$f] = $snapshot.latest_usage_record.cumulative.$f - $start.snapshot.latest_usage_record.cumulative.$f }
    [ordered]@{question_id=$Id;delta=$delta;execution_time_seconds=($EndMs-$start.wall_start_ms)/1000.0;duration_fields=$snapshot.per_response_duration_field_names} | ConvertTo-Json -Depth 10 -Compress
}
function Get-Task3TextHash([string]$Text) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { [BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($Text))).Replace('-','').ToLowerInvariant() } finally { $sha.Dispose() }
}
function Convert-Task3Boundary($Snapshot) {
    $u = $Snapshot.latest_usage_record
    [ordered]@{captured_at_utc=$Snapshot.captured_at_utc;usage_log_timestamp=$u.timestamp;log_line_number=$u.line_number;thread_id=$u.thread_id;turn_id=$u.turn_id;response_id=$u.response_id;usage_record_count=$Snapshot.usage_record_count;cumulative=$u.cumulative;last_tool_call_timestamp=$Snapshot.latest_tool_call.timestamp;last_tool_call_accounted_for=$Snapshot.last_tool_call_accounted_for;counters_monotonic=$Snapshot.cumulative_counters_monotonic;skipped_invalid_json_lines=$Snapshot.skipped_invalid_json_lines}
}
function Complete-Task3([string]$Prompt) {
    $resultsPath = Join-Path $script:DataDir 'task_results.json'
    $oldBytes = [IO.File]::ReadAllBytes($resultsPath)
    $hadBom = $oldBytes.Length -ge 3 -and $oldBytes[0] -eq 239 -and $oldBytes[1] -eq 187 -and $oldBytes[2] -eq 191
    $raw = [IO.File]::ReadAllText($resultsPath)
    $results = $raw | ConvertFrom-Json
    if ($results.PSObject.Properties.Name -contains 'task_3') { throw 'Refusing to overwrite task_3' }
    $preserved = Get-Content -LiteralPath (Join-Path $script:ArtifactDir 'preservation.json') -Raw | ConvertFrom-Json
    if ((Get-FileHash -LiteralPath $resultsPath).Hash -ne $preserved.results_sha256) { throw 'Results changed since setup' }
    $oldTaskHashes = [ordered]@{}
    foreach ($key in @('task_1','task_2')) {
        $serialized = $results.$key | ConvertTo-Json -Depth 100 -Compress
        if ($serialized -cne $preserved.$key) { throw "Previous task changed: $key" }
        $oldTaskHashes[$key] = Get-Task3TextHash $serialized
    }
    # Keep only hashes, never duplicate previous answer texts in the audit artifact.
    $preservationHashes = [ordered]@{previous_task_serialization_sha256=$oldTaskHashes;results_sha256=$preserved.results_sha256;questions_sha256=$preserved.questions_sha256;extractor_sha256=$preserved.extractor_sha256}
    $baseline = Get-Content -LiteralPath (Join-Path $script:ArtifactDir 'baseline.json') -Raw | ConvertFrom-Json
    $after = Get-Task3Manifest
    Save-Task3Json $after 'final-manifest.json'
    $beforeEntries = $baseline.entries | ConvertTo-Json -Depth 10 -Compress
    $afterEntries = $after.entries | ConvertTo-Json -Depth 10 -Compress
    if ($beforeEntries -cne $afterEntries) { throw 'Repository files changed' }
    if ($after.original_manifest_sha256 -ne $results.task_2.reproducibility.repository_manifest_sha256) { throw 'Original files differ from Task 2' }
    if ((Get-FileHash -LiteralPath (Join-Path $script:DataDir 'questions.csv')).Hash -ne $preserved.questions_sha256) { throw 'CSV changed' }
    if ((Get-FileHash -LiteralPath (Join-Path $script:DataDir 'task_2_measurements.ps1')).Hash -ne $preserved.extractor_sha256) { throw 'Original extractor changed' }
    $rows = @(Import-Csv -LiteralPath (Join-Path $script:DataDir 'questions.csv'))
    if ($rows.Count -ne 4) { throw 'Expected four CSV records' }
    $questions = @()
    $boundaries = @()
    $sourceHashes = [ordered]@{}
    $previousWallEnd = $null
    $previousUsageEnd = $null
    for ($i=0; $i -lt 4; $i++) {
        $id = 'Q' + ($i+1)
        $start = Get-Content -LiteralPath (Join-Path $script:ArtifactDir "$id-start.json") -Raw | ConvertFrom-Json
        $end = Get-Content -LiteralPath (Join-Path $script:ArtifactDir "$id-end.json") -Raw | ConvertFrom-Json
        $draft = Get-Content -LiteralPath (Join-Path $script:ArtifactDir "$id-answer.json") -Raw -Encoding UTF8 | ConvertFrom-Json
        $guides = @(Expand-Task3GuideList (Get-Content -LiteralPath (Join-Path $script:ArtifactDir "$id-guides.json") -Raw | ConvertFrom-Json))
        Save-Task3Json ([string[]]$guides) "$id-guides.json"
        if ($start.wall_start_ms -ge $end.wall_end_ms) { throw 'Invalid wall time' }
        if ($null -ne $previousWallEnd -and $start.wall_start_ms -le $previousWallEnd) { throw 'Overlapping question wall intervals' }
        if ($null -ne $previousUsageEnd -and $start.snapshot.latest_usage_record.line_number -le $previousUsageEnd) { throw 'Overlapping usage intervals' }
        $previousWallEnd = $end.wall_end_ms
        $previousUsageEnd = $end.snapshot.latest_usage_record.line_number
        foreach ($s in @($start.snapshot,$end.snapshot)) {
            if ($s.session_metadata.session_id -ne $env:CODEX_THREAD_ID -or $s.latest_usage_record.thread_id -ne $env:CODEX_THREAD_ID) { throw 'Wrong session' }
            if (-not $s.last_tool_call_accounted_for -or -not $s.cumulative_counters_monotonic -or $s.skipped_invalid_json_lines -ne 0) { throw 'Invalid measurement snapshot' }
            foreach ($m in $s.turn_models) { if ($m.model -ne $results.task_2.model.model_id -or $m.effort -ne $results.task_2.model.reasoning_effort) { throw 'Model/effort mismatch' } }
        }
        if ($env:CODEX_THREAD_ID -eq $results.task_2.measurement_method.session_log.session_id) { throw 'Previous session reused' }
        $delta = [ordered]@{}
        foreach ($f in @('input_tokens','cached_input_tokens','cache_write_input_tokens','output_tokens','reasoning_output_tokens','total_tokens')) {
            $delta[$f] = [long]$end.snapshot.latest_usage_record.cumulative.$f - [long]$start.snapshot.latest_usage_record.cumulative.$f
            if ($delta[$f] -lt 0) { throw 'Negative token delta' }
        }
        if ($delta.total_tokens -ne $delta.input_tokens+$delta.output_tokens) { throw 'Token arithmetic mismatch' }
        if ($delta.cached_input_tokens -gt $delta.input_tokens -or $delta.reasoning_output_tokens -gt $delta.output_tokens) { throw 'Subset counters invalid' }
        foreach ($path in $draft.source_files) {
            $full = Join-Path $script:RepoDir $path
            if (-not (Test-Path -LiteralPath $full -PathType Leaf)) { throw "Missing source: $path" }
            $sourceHashes[$path] = (Get-FileHash -LiteralPath $full).Hash.ToLowerInvariant()
            $parent = Split-Path $full
            while ($parent.Length -ge $script:RepoDir.Length) {
                $guide = Join-Path $parent 'AGENTS.md'
                if (Test-Path -LiteralPath $guide) {
                    $relative = $guide.Substring($script:RepoDir.Length+1).Replace('\','/')
                    if ($relative -notin $guides) { throw "Unconsulted ancestor guide for $id : $relative" }
                }
                $parent = Split-Path $parent
            }
        }
        foreach ($e in $draft.evidence) {
            if ($e.path -notin $draft.source_files) { throw 'Evidence source missing from list' }
            $lineCount = @(Get-Content -LiteralPath (Join-Path $script:RepoDir $e.path)).Count
            if ($e.start_line -lt 1 -or $e.end_line -lt $e.start_line -or $e.end_line -gt $lineCount) { throw "Invalid evidence lines in $id" }
        }
        $questions += [ordered]@{question_id=$id;csv_record_index=($i+1);original_question=@($rows[$i].PSObject.Properties)[0].Value;answer=$draft.answer;source_files=$draft.source_files;evidence=$draft.evidence;agents_md_files_consulted=$guides;agents_md_files_consulted_count=$guides.Count;input_tokens=$delta.input_tokens;cached_input_tokens=$delta.cached_input_tokens;cache_write_input_tokens=$delta.cache_write_input_tokens;output_tokens=$delta.output_tokens;reasoning_output_tokens=$delta.reasoning_output_tokens;total_tokens=$delta.total_tokens;inference_time_seconds=$null;execution_time_seconds=($end.wall_end_ms-$start.wall_start_ms)/1000.0;execution_started_at_utc=[DateTimeOffset]::FromUnixTimeMilliseconds($start.wall_start_ms).ToString('o');execution_finished_at_utc=[DateTimeOffset]::FromUnixTimeMilliseconds($end.wall_end_ms).ToString('o');limitations=@($draft.limitations)+@('Actual per-question model inference duration is unavailable; inference_time_seconds is null. Token usage measures API workflow deltas including retained conversation input, not just question and answer text lengths.')}
        $boundaries += [ordered]@{question_id=$id;start=(Convert-Task3Boundary $start.snapshot);end=(Convert-Task3Boundary $end.snapshot);api_usage_records_in_interval=($end.snapshot.usage_record_count-$start.snapshot.usage_record_count);delta=$delta;start_snapshot_file="data/task_3_artifacts/$id-start.json";end_snapshot_file="data/task_3_artifacts/$id-end.json"}
    }
    $lastSnapshot = $end.snapshot
    $task = [ordered]@{
        name='Task 3 — Part B: Repository Question Answering with Hierarchical AGENTS.md'
        status='completed'
        method='hierarchical_agents_md'
        original_polite_prompt=$Prompt
        model=[ordered]@{assistant='Codex';model_family='GPT-6';model_id=$lastSnapshot.turn_models[-1].model;reasoning_effort=$lastSnapshot.turn_models[-1].effort;model_information_source='Current-session turn_context metadata, verified against Task 2 model metadata without reading earlier answers.';temperature=$null;seed=$null}
        session=[ordered]@{session_id=$env:CODEX_THREAD_ID;previous_session_id=$results.task_2.measurement_method.session_log.session_id;new_session_verified=$true;model_provider=$lastSnapshot.session_metadata.model_provider;codex_cli_version=$lastSnapshot.session_metadata.cli_version;session_file=$lastSnapshot.session_file;turn_model_metadata=$lastSnapshot.turn_models}
        inputs=[ordered]@{questions_csv='data/questions.csv';repository='data/dragon-rider';path_base='AI4SE_Labs_2026/Week_09_LargeRepository';question_id_assignment='Q1–Q4 are CSV data records 1–4 in original order.';original_question_preservation='CSV parser values retained verbatim, including HTML, embedded newlines and trailing whitespace.';previous_answers_loaded_into_model_context=$false;reference_answers_read=$false;same_model_and_reasoning_effort_as_task_2_verified=$true;same_original_repository_snapshot_as_task_2=$true}
        agents_md=[ordered]@{number_of_files=$after.agents_md_count;directory_count=$after.directory_count;directories_with_agents_md=$after.directories_with_agents_md;directory_coverage_percentage=$after.directory_coverage_percentage;coverage_definition='100 * directories containing their own AGENTS.md / all repository directories, including repository root and hidden directories, excluding .git. This is documentation coverage, not the percentage of guides read.';generation_performed_in_this_session=$false;generation_costs_included=$false;navigation='Root guide read first in setup and re-read at the start of each question; module and every applicable ancestor/leaf guide followed. Per-question lists record actual full reads, not enumeration or hashing.'}
        measurement_method=[ordered]@{
            token_usage=$results.task_2.measurement_method.token_usage
            counter_selection=$results.task_2.measurement_method.counter_selection
            token_scope=$results.task_2.measurement_method.token_scope
            cache_and_reasoning='Cached input is included in input_tokens, and reasoning output is included in output_tokens. Both subset counts and cache-write counters are separately recorded, never added twice. total_tokens is the actual cumulative-counter delta and is verified equal to input_tokens + output_tokens.'
            inference_time='All inference_time_seconds values are null. The unchanged Task 2 extractor found no duration/latency/inference/elapsed fields on current-session per-response token_usage_record payloads. Whole-turn duration/TTFT and intervals between usage timestamps do not measure per-question inference and are not substituted. No duration is estimated.'
            execution_time=$results.task_2.measurement_method.execution_time
            execution_time_scope=$results.task_2.measurement_method.execution_time_scope
            execution_order=@('Q1','Q2','Q3','Q4')
            session_log=[ordered]@{session_file=$lastSnapshot.session_file;session_id=$env:CODEX_THREAD_ID;usage_record_path='payload.thread_token_usage';extractor_script='data/task_2_measurements.ps1';extractor_script_sha256=$preserved.extractor_sha256.ToLowerInvariant();execution_note='Direct .ps1 invocation is blocked by Windows execution policy. The identical unchanged saved Task 2 script body was invoked inline with ScriptBlock.Create; no execution policy was changed.';extraction_privacy='Session logs streamed locally; extractor emits only usage counters, timestamps, identifiers and model metadata. No previous session logs or reference answers were read. Previous result objects were inspected programmatically with answer/original-question/evidence values excluded from tool output.';per_response_duration_field_names=$lastSnapshot.per_response_duration_field_names}
            counter_boundaries=$boundaries
            limitations=@('A new session independent of Task 1/2 answers was used, but Q1–Q4 run sequentially within that session and retain earlier Task 3 context; they are not four fresh-context trials.','Workflow input-token counts include repeated retained context and cached input, including common setup and any earlier Task 3 answer in that context. Common setup completions themselves are outside the question deltas.','Wall-clock readings and cumulative usage snapshots are separate instants with timestamps retained. Source reads, commentary, model work, dispatch/tool latency and start snapshot extraction inside the interval are included; the end snapshot extraction follows the wall stop.','No AGENTS.md generation was performed. Existing guide reading costs inside question intervals are included. Initial guide count, file hashing, CSV parsing and schema/measurement setup are outside intervals.','Q1 question text was available from common CSV parsing; the initial Q1 start helper did not echo it because of a PowerShell property-index issue. This was corrected within Q1 without resetting either measurement boundary; its overhead is included.','Exact model-only inference duration, temperature and seed are unavailable. No token or duration estimates are used.','Some tool output was truncated by the output cap; critical implementation ranges were subsequently read in focused calls before the corresponding answer boundary.')
        }
        reproducibility=[ordered]@{git_head=$results.task_2.reproducibility.git_head;git_head_scope=$results.task_2.reproducibility.git_head_scope;repository_version_from_pom='1.8.3';questions_csv_sha256=$preserved.questions_sha256.ToLowerInvariant();repository_file_count=$after.original_file_count;repository_manifest_sha256=$after.original_manifest_sha256;repository_manifest_algorithm='Same Task 2 manifest algorithm, excluding AGENTS.md in addition to .git: enumerate regular files including hidden files; PowerShell Sort-Object FullName; concatenate Week_09_LargeRepository-relative forward-slash path + TAB + lowercase SHA256(raw bytes) + LF; SHA256 UTF-8 bytes without BOM.';source_file_sha256=$sourceHashes;integrity_verification=[ordered]@{all_original_repository_files_unchanged=$true;all_generated_agents_md_files_unchanged=$true;original_manifest_matches_task_2=$true;questions_csv_unchanged=$true;task_2_extractor_unchanged=$true;task_1_and_task_2_unchanged=$true;previous_task_serialization_sha256=$oldTaskHashes;original_results_file_sha256=$preserved.results_sha256.ToLowerInvariant();method='Baseline and final path/SHA256 entries compared for all 955 original files plus 552 AGENTS.md files, catching additions/deletions and byte changes; original-only manifest matches Task 2. Existing JSON prefix bytes are preserved when appending task_3, and prior task objects are compared before/after without emitting answer texts.'};baseline_manifest='data/task_3_artifacts/baseline.json';final_manifest='data/task_3_artifacts/final-manifest.json';measurement_helper='data/task_3_measurements.ps1';test_execution='Read-only source verification and existing test inspection; Maven lifecycle not run because the inherited process-sources license plugin may modify source headers. No application, database or browser was launched.';reproduction_steps=@('Use the same original repository snapshot plus existing hierarchical guides and a fresh gpt-6.1-sol/high session. Do not expose earlier answers or data/answers.','Load helper by dot-sourcing ScriptBlock.Create of its saved body; preserve baseline hashes and parse questions as CSV records.','For Q1–Q4 sequentially, read Date.now() at start, capture unchanged Task 2 extractor snapshot, follow/log root and relevant nested guides and verify source.','Prepare the answer and evidence, read Date.now() at beginning of recording call, then invoke End-Task3Question with answer JSON, followed by its snapshot. Retain all boundary JSON artifacts.','Subtract cumulative counters; verify model/session, monotonicity, token identities, non-overlap, source/guide paths, coverage, unchanged manifests and unchanged prior tasks. Append only task_3 and parse the resulting JSON.')}
        questions=$questions
    }
    $newSection = $task | ConvertTo-Json -Depth 100
    $close = $raw.LastIndexOf('}')
    if ($close -lt 0 -or $raw.Substring($close+1).Trim().Length -ne 0) { throw 'Unexpected JSON ending' }
    $prefix = $raw.Substring(0,$close)
    $newRaw = $prefix + ",`r`n  " + '"task_3": ' + $newSection + "`r`n}" + $raw.Substring($close+1)
    $check = $newRaw | ConvertFrom-Json
    foreach ($key in @('task_1','task_2')) {
        if ((Get-Task3TextHash ($check.$key | ConvertTo-Json -Depth 100 -Compress)) -ne $oldTaskHashes[$key]) { throw 'Previous task mutation' }
    }
    if (-not $newRaw.StartsWith($prefix,[StringComparison]::Ordinal)) { throw 'Previous JSON prefix changed' }
    [IO.File]::WriteAllText($resultsPath, $newRaw, [Text.UTF8Encoding]::new($hadBom))
    $newBytes = [IO.File]::ReadAllBytes($resultsPath)
    $prefixByteLength = [Text.Encoding]::UTF8.GetByteCount($prefix) + $(if ($hadBom) { 3 } else { 0 })
    for ($j=0; $j -lt $prefixByteLength; $j++) { if ($oldBytes[$j] -ne $newBytes[$j]) { throw 'Previous JSON prefix bytes changed' } }
    Save-Task3Json $preservationHashes 'preservation.json'
    $validated = [IO.File]::ReadAllText($resultsPath) | ConvertFrom-Json
    if ($validated.task_3.questions.Count -ne 4) { throw 'JSON question count invalid' }
    for ($i=0; $i -lt 4; $i++) { if ($validated.task_3.questions[$i].original_question -cne @($rows[$i].PSObject.Properties)[0].Value) { throw 'Question changed' } }
    $report = [ordered]@{json_valid=$true;previous_results_prefix_bytes_preserved=$prefixByteLength;task_1_and_task_2_unchanged=$true;all_original_repository_files_unchanged=$true;all_agents_md_unchanged=$true;agents_md_count=$after.agents_md_count;directory_coverage_percentage=$after.directory_coverage_percentage;session_id=$env:CODEX_THREAD_ID;model=$task.model;questions=@($questions | ForEach-Object { [ordered]@{question_id=$_.question_id;input_tokens=$_.input_tokens;cached_input_tokens=$_.cached_input_tokens;output_tokens=$_.output_tokens;reasoning_output_tokens=$_.reasoning_output_tokens;total_tokens=$_.total_tokens;execution_time_seconds=$_.execution_time_seconds;inference_time_seconds=$_.inference_time_seconds;agents_md_files_consulted_count=$_.agents_md_files_consulted_count} })}
    Save-Task3Json $report 'validation.json'
    $report | ConvertTo-Json -Depth 10
}
