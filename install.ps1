# Kimi Multi-Agent Coding Setup Installer
# Run this in PowerShell to install the skill and launcher on a new machine.

param(
    [switch]$SkipProfile,
    [string]$SkillSourceDir = "$PSScriptRoot\multi-agent-coding-skill"
)

$ErrorActionPreference = "Stop"

# Validate source
if (-not (Test-Path "$SkillSourceDir\SKILL.md")) {
    Write-Error "Skill source not found at $SkillSourceDir. Run this script from the repo root."
    exit 1
}

# Target directories
$skillsTargetDir = "$env:USERPROFILE\.config\agents\skills\multi-agent-coding"
$kimiConfigDir = "$env:USERPROFILE\.kimi"
$ps7ProfileDir = "$env:USERPROFILE\Documents\PowerShell"
$winPsProfileDir = "$env:USERPROFILE\Documents\WindowsPowerShell"

# Install skill
Write-Host "Installing skill to $skillsTargetDir..." -ForegroundColor Cyan
if (Test-Path $skillsTargetDir) {
    Remove-Item -Recurse -Force $skillsTargetDir
}
Copy-Item -Recurse -Path $SkillSourceDir -Destination $skillsTargetDir

# Update config.toml
$configFile = "$kimiConfigDir\config.toml"
$extraSkillLine = 'extra_skill_dirs = ["C:/Users/' + $env:USERNAME + '/.config/agents/skills"]'

if (Test-Path $configFile) {
    $content = Get-Content $configFile -Raw
    if ($content -match 'extra_skill_dirs\s*=') {
        $content = $content -replace 'extra_skill_dirs\s*=\s*\[.*?\]', $extraSkillLine
    } else {
        $content = $content.TrimEnd() + "`n$extraSkillLine`n"
    }
    if ($content -notmatch 'merge_all_available_skills\s*=\s*true') {
        $content = $content.TrimEnd() + "`nmerge_all_available_skills = true`n"
    }
    Set-Content -Path $configFile -Value $content -NoNewline
    Write-Host "Updated $configFile" -ForegroundColor Green
} else {
    Write-Host "Kimi config not found at $configFile. Please install Kimi Code CLI first." -ForegroundColor Red
    exit 1
}

# Copy scripts to a known location for the launcher
$scriptsTargetDir = "$kimiConfigDir\scripts"
if (Test-Path "$PSScriptRoot\scripts") {
    if (Test-Path $scriptsTargetDir) {
        Remove-Item -Recurse -Force $scriptsTargetDir
    }
    Copy-Item -Recurse -Path "$PSScriptRoot\scripts" -Destination $scriptsTargetDir
    Write-Host "Installed scripts to $scriptsTargetDir" -ForegroundColor Green
}

# Copy MCP template if no mcp.json exists
$mcpExample = "$PSScriptRoot\mcp.json.example"
$mcpTarget = "$kimiConfigDir\mcp.json"
if (Test-Path $mcpExample) {
    if (-not (Test-Path $mcpTarget)) {
        Copy-Item -Path $mcpExample -Destination $mcpTarget
        Write-Host "Copied MCP template to $mcpTarget (fill in credentials to use)." -ForegroundColor Yellow
    } else {
        Write-Host "MCP config already exists at $mcpTarget (not overwritten)." -ForegroundColor DarkGray
    }
}

# Install PowerShell profile
if (-not $SkipProfile) {
    $profileContent = Get-Content "$PSScriptRoot\powershell-profile.ps1" -Raw

    New-Item -ItemType Directory -Force -Path $ps7ProfileDir | Out-Null
    New-Item -ItemType Directory -Force -Path $winPsProfileDir | Out-Null

    $ps7Profile = "$ps7ProfileDir\Microsoft.PowerShell_profile.ps1"
    $winPsProfile = "$winPsProfileDir\Microsoft.PowerShell_profile.ps1"

    Set-Content -Path $ps7Profile -Value $profileContent
    Set-Content -Path $winPsProfile -Value $profileContent

    Write-Host "Installed PowerShell profile to:" -ForegroundColor Green
    Write-Host "  $ps7Profile" -ForegroundColor DarkGray
    Write-Host "  $winPsProfile" -ForegroundColor DarkGray
}

Write-Host "" -ForegroundColor Cyan
Write-Host "Installation complete!" -ForegroundColor Cyan
Write-Host "Open a new PowerShell window and run: kimi-work-here" -ForegroundColor Cyan
