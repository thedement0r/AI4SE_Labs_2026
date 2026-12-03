param(
    [string]$SessionId = $env:CODEX_THREAD_ID,
    [string]$SessionsRoot = (Join-Path $env:USERPROFILE '.codex/sessions')
)

# Read the current session locally. Emit only usage, identifiers, model metadata,
# and timestamps; never emit prompts, answers, reasoning, or tool arguments.
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($SessionId)) { throw 'SessionId is required.' }
$files = @(Get-ChildItem -LiteralPath $SessionsRoot -Recurse -File -Filter "*$SessionId*.jsonl")
if ($files.Count -ne 1) { throw "Expected one session log; found $($files.Count)." }
$file = $files[0]
$snapshot = $null
for ($attempt = 0; $attempt -lt 20; $attempt++) {
    $stream = [IO.File]::Open($file.FullName, [IO.FileMode]::Open,
        [IO.FileAccess]::Read, ([IO.FileShare]::ReadWrite -bor [IO.FileShare]::Delete))
    $reader = [IO.StreamReader]::new($stream)
    $lineNumber = 0
    $invalidLines = 0
    $usageRecordCount = 0
    $latestUsage = $null
    $latestTokenEvent = $null
    $latestToolCall = $null
    $previousTotals = $null
    $monotonic = $true
    $models = [System.Collections.Generic.List[object]]::new()
    $sessionMetadata = $null
    $durationFieldNames = [System.Collections.Generic.HashSet[string]]::new()
    $fields = @('input_tokens', 'cached_input_tokens', 'cache_write_input_tokens',
        'output_tokens', 'reasoning_output_tokens', 'total_tokens')
    try {
        while ($null -ne ($line = $reader.ReadLine())) {
            $lineNumber++
            try { $item = $line | ConvertFrom-Json } catch { $invalidLines++; continue }
            if ($item.type -eq 'session_meta') {
                $sessionMetadata = [ordered]@{
                    session_id = $item.payload.id
                    model_provider = $item.payload.model_provider
                    cli_version = $item.payload.cli_version
                }
            }
            if ($item.type -eq 'turn_context') {
                $models.Add([ordered]@{ timestamp = $item.timestamp
                    model = $item.payload.model; effort = $item.payload.effort })
            }
            if ($item.type -eq 'response_item' -and
                $item.payload.type -in @('function_call', 'custom_tool_call')) {
                $latestToolCall = [ordered]@{ timestamp = $item.timestamp
                    line_number = $lineNumber; call_id = $item.payload.call_id }
            }
            if ($item.type -eq 'event_msg' -and $item.payload.type -eq 'token_count') {
                $latestTokenEvent = [ordered]@{ timestamp = $item.timestamp
                    line_number = $lineNumber
                    cumulative = $item.payload.info.total_token_usage }
            }
            if ($item.type -eq 'token_usage_record') {
                $usageRecordCount++
                $counters = [ordered]@{}
                foreach ($field in $fields) {
                    $value = $item.payload.thread_token_usage.$field
                    if ($null -eq $value) { throw "Missing cumulative counter: $field" }
                    $counters[$field] = [long]$value
                    if ($null -ne $previousTotals -and $counters[$field] -lt $previousTotals[$field]) {
                        $monotonic = $false
                    }
                }
                $previousTotals = $counters
                $latestUsage = [ordered]@{ timestamp = $item.timestamp
                    line_number = $lineNumber
                    thread_id = $item.payload.thread_id
                    turn_id = $item.payload.turn_id
                    response_id = $item.payload.response_id
                    cumulative = $counters }
                foreach ($property in $item.payload.PSObject.Properties) {
                    if ($property.Name -match 'duration|latency|inference|elapsed') {
                        [void]$durationFieldNames.Add($property.Name)
                    }
                }
            }
        }
    } finally { $reader.Dispose() }
    $currentCallAccounted = $null -ne $latestUsage -and $null -ne $latestToolCall -and
        [DateTimeOffset]::Parse($latestUsage.timestamp) -ge [DateTimeOffset]::Parse($latestToolCall.timestamp)
    $snapshot = [ordered]@{
        captured_at_utc = [DateTimeOffset]::UtcNow.ToString('o')
        session_file = $file.FullName
        session_metadata = $sessionMetadata
        turn_models = @($models.ToArray())
        usage_record_count = $usageRecordCount
        cumulative_counters_monotonic = $monotonic
        last_tool_call_accounted_for = $currentCallAccounted
        skipped_invalid_json_lines = $invalidLines
        latest_usage_record = $latestUsage
        latest_token_count_event = $latestTokenEvent
        latest_tool_call = $latestToolCall
        per_response_duration_field_names = @($durationFieldNames)
    }
    if ($currentCallAccounted -and $invalidLines -eq 0) { break }
    Start-Sleep -Milliseconds 100
}
if (-not $snapshot.cumulative_counters_monotonic) { throw 'Cumulative counters decreased.' }
if (-not $snapshot.last_tool_call_accounted_for) { throw 'Usage for the current tool-call response has not been flushed.' }
if ($snapshot.skipped_invalid_json_lines -ne 0) { throw 'Incomplete or invalid log records prevent a reliable boundary.' }
if ($snapshot.latest_usage_record.thread_id -ne $SessionId) { throw 'Usage belongs to a different thread.' }
$snapshot | ConvertTo-Json -Depth 10 -Compress
