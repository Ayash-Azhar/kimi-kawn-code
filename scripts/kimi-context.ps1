# Kimi Context Monitor PowerShell wrapper
# Usage:
#   .\kimi-context.ps1           # one-shot snapshot
#   .\kimi-context.ps1 -Watch    # live monitor
#   .\kimi-context.ps1 -Session C:\Users\ayash\.kimi\sessions\...\...\

param(
    [switch]$Watch,
    [string]$Session,
    [double]$Interval = 2.0
)

# Ensure UTF-8 in the console so progress bar and emojis render correctly
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
chcp 65001 | Out-Null

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$monitorScript = Join-Path $scriptDir "kimi-context-monitor.py"

if (-not (Test-Path $monitorScript)) {
    Write-Error "Monitor script not found: $monitorScript"
    exit 1
}

$argsList = @()
if ($Watch) {
    $argsList += "--watch"
}
if ($Session) {
    $argsList += "--session"
    $argsList += $Session
}
if ($Interval -ne 2.0) {
    $argsList += "--interval"
    $argsList += $Interval
}

& python "$monitorScript" @argsList
