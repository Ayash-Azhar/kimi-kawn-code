# KimiCode Multi-Agent Coding Launcher

# Ensure KimiCode CLI is on PATH
$kimiBinDir = "$env:USERPROFILE\AppData\Roaming\Antigravity IDE\User\globalStorage\moonshot-ai.kimi-code\bin\kimi"
if (Test-Path $kimiBinDir) {
    $currentPath = [Environment]::GetEnvironmentVariable("PATH", "Process")
    if ($currentPath -notlike "*$kimiBinDir*") {
        [Environment]::SetEnvironmentVariable("PATH", "$kimiBinDir;$currentPath", "Process")
    }
}

function kimi-work {
    param(
        [string]$ProjectPath,
        [switch]$Here
    )

    if ($Here) {
        $ProjectPath = Get-Location | Select-Object -ExpandProperty Path
    }

    if (-not $ProjectPath) {
        $fzf = Get-Command fzf -ErrorAction SilentlyContinue
        if ($fzf) {
            $projectsRoot = if ($env:PROJECTS_ROOT) { $env:PROJECTS_ROOT } else { "$env:USERPROFILE\Projects" }
            if (-not (Test-Path $projectsRoot)) {
                $projectsRoot = "$env:USERPROFILE"
            }
            $ProjectPath = fzf --walker=dir --walker-root=$projectsRoot
        }
        else {
            Write-Host "fzf not found. Please install fzf or provide a path: kimi-work C:\path\to\project" -ForegroundColor Yellow
            return
        }
    }

    if (-not (Test-Path $ProjectPath)) {
        Write-Error "Project path not found: $ProjectPath"
        return
    }

    $resolved = Resolve-Path $ProjectPath | Select-Object -ExpandProperty Path
    Set-Location $resolved

    Write-Host "Starting KimiCode in: $resolved" -ForegroundColor Cyan
    kimi --work-dir "$resolved"
}

function kimi-work-here {
    $here = Get-Location | Select-Object -ExpandProperty Path
    Set-Location $here
    Write-Host "Starting KimiCode in current directory: $here" -ForegroundColor Cyan
    kimi --work-dir "$here"
}

Set-Alias -Name kw -Value kimi-work
Set-Alias -Name kwh -Value kimi-work-here

# Kimi Context Monitor
function kimi-context {
    param(
        [switch]$Watch,
        [string]$Session,
        [double]$Interval = 2.0
    )

    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
    chcp 65001 | Out-Null

    $monitorScript = "$env:USERPROFILE\.kimi\scripts\kimi-context-monitor.py"
    if (-not (Test-Path $monitorScript)) {
        # Fallback for local development
        $monitorScript = "$PSScriptRoot\scripts\kimi-context-monitor.py"
    }
    if (-not (Test-Path $monitorScript)) {
        Write-Error "Context monitor script not found at $monitorScript"
        return
    }

    $argsList = @()
    if ($Watch) { $argsList += "--watch" }
    if ($Session) { $argsList += "--session"; $argsList += $Session }
    if ($Interval -ne 2.0) { $argsList += "--interval"; $argsList += $Interval }

    & python "$monitorScript" @argsList
}

Set-Alias -Name kctx -Value kimi-context

Write-Host "KimiCode multi-agent coding setup loaded: kimi-work, kw, kimi-work-here, kwh, kimi-context, kctx" -ForegroundColor DarkGray
