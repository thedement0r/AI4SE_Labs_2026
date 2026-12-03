function Get-Task4Snapshot([string]$QuestionId, [string]$Boundary) {
    $snapshot = & ([scriptblock]::Create([IO.File]::ReadAllText((Join-Path $PWD 'data/task_2_measurements.ps1')))) | ConvertFrom-Json
    $snapshot | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath "data/task_4_artifacts/$QuestionId-$Boundary.json" -Encoding UTF8
    return $snapshot
}

function Expand-Task4SearchRecords($Value) {
    if ($Value -is [array]) { foreach ($item in $Value) { Expand-Task4SearchRecords $item } }
    elseif ($null -ne $Value -and $Value.PSObject.Properties.Name -contains 'command') { $Value }
}

function Invoke-Task4Search([string]$QuestionId, [string]$Command) {
    $logPath = "data/task_4_artifacts/$QuestionId-searches.json"
    $records = @()
    if (Test-Path -LiteralPath $logPath) { $records = @(Expand-Task4SearchRecords (Get-Content -LiteralPath $logPath -Raw | ConvertFrom-Json)) }
    $started = [DateTimeOffset]::UtcNow.ToString('o')
    $result = @(& ([scriptblock]::Create($Command)) 2>&1 | ForEach-Object { "$_" })
    $code = $LASTEXITCODE
    $records += [ordered]@{ command=$Command; working_directory=$PWD.Path; started_at_utc=$started; exit_code=$code; output=$result }
    ConvertTo-Json -InputObject $records -Depth 8 | Set-Content -LiteralPath $logPath -Encoding UTF8
    $result
}
