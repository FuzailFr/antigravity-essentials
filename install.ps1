$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$Esc = [char]27
$Reset  = "$Esc[0m"
$Bold   = "$Esc[1m"
$Dim    = "$Esc[2m"
$Cyan   = "$Esc[36m"
$Purple = "$Esc[35m"
$Green  = "$Esc[32m"
$White  = "$Esc[97m"
$Red    = "$Esc[31m"

$RepoUrl   = "https://github.com/FuzailFr/antigravity-essentials.git"
$TargetDir = if ($env:AGY_INSTALL_DIR) { $env:AGY_INSTALL_DIR } else { Join-Path $env:USERPROFILE ".gemini\config\plugins\antigravity-essentials" }
$DisplayPath = $TargetDir.Replace($env:USERPROFILE, "~").Replace("\", "/")

function Show-Header {
    Write-Host ""
    Write-Host "   ${Cyan}╔═╗╔╗╔╔╦╗╦╔═╗╦═╗╔═╗╦  ╦╦╔╦╗╦ ╦${Reset}"
    Write-Host "   ${Cyan}╠═╣║║║ ║ ║║ ╦╠╦╝╠═╣╚╗╔╝║ ║ ╚╦╝${Reset}"
    Write-Host "   ${Purple}╩ ╩╝╚╝ ╩ ╩╚═╝╩╚═╩ ╩ ╚╝ ╩ ╩  ╩${Reset}   ${Bold}${White}essentials${Reset} ${Dim}v1.3.0${Reset}"
    Write-Host ""
    Write-Host " ${Dim}┌${Reset}  ${Bold}${White}Antigravity Essentials${Reset}  ${Dim}—  by FuzailFr${Reset}"
    Write-Host " ${Dim}│${Reset}"
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host " ${Red}✗${Reset} Git not found. Install Git first: https://git-scm.com"
    exit 1
}

Show-Header
Write-Host " ${Cyan}◆${Reset}  ${Bold}Installing developer powerpack...${Reset}"

$ParentDir = Split-Path -Parent $TargetDir
if (-not (Test-Path $ParentDir)) {
    New-Item -ItemType Directory -Path $ParentDir -Force | Out-Null
}

if (Test-Path (Join-Path $TargetDir ".git")) {
    git -C $TargetDir pull --ff-only --quiet
    if ($LASTEXITCODE -ne 0) { throw "Failed to update existing repository." }
    Write-Host " ${Dim}│${Reset}  ${Green}✓${Reset} Updated repository at ${Cyan}$DisplayPath${Reset}"
} elseif (Test-Path $TargetDir) {
    Remove-Item -Path $TargetDir -Recurse -Force
    git clone --quiet $RepoUrl $TargetDir
    if ($LASTEXITCODE -ne 0) { throw "Failed to clone repository." }
    Write-Host " ${Dim}│${Reset}  ${Green}✓${Reset} Cloned repository to ${Cyan}$DisplayPath${Reset}"
} else {
    git clone --quiet $RepoUrl $TargetDir
    if ($LASTEXITCODE -ne 0) { throw "Failed to clone repository." }
    Write-Host " ${Dim}│${Reset}  ${Green}✓${Reset} Cloned repository to ${Cyan}$DisplayPath${Reset}"
}

$ManifestPath = Join-Path $TargetDir "plugin.json"
$SkillsDir    = Join-Path $TargetDir "skills"
$TemplatesDir = Join-Path $TargetDir "templates"

if (-not (Test-Path $ManifestPath) -or -not (Test-Path $SkillsDir) -or -not (Test-Path $TemplatesDir)) {
    Write-Host " ${Dim}│${Reset}  ${Red}✗${Reset} Manifest verification failed."
    exit 1
}

$SkillCount    = (Get-ChildItem -Path $SkillsDir -Directory).Count
$TemplateCount = (Get-ChildItem -Path $TemplatesDir -File).Count

Write-Host " ${Dim}│${Reset}  ${Green}✓${Reset} Verified ${White}$SkillCount${Reset} skill modules & ${White}$TemplateCount${Reset} multi-platform templates"
Write-Host " ${Dim}│${Reset}"
Write-Host " ${Dim}├${Reset}  ${Bold}${White}Loaded Modules${Reset}"
Write-Host " ${Dim}│${Reset}  ${Purple}•${Reset} ${White}jagoan v2.1${Reset}    ${Dim}—  Full-stack, security audit, ML & git${Reset}"
Write-Host " ${Dim}│${Reset}  ${Purple}•${Reset} ${White}ponytail${Reset}       ${Dim}—  YAGNI & pragmatic review${Reset}"
Write-Host " ${Dim}│${Reset}  ${Purple}•${Reset} ${White}anti-slop${Reset}      ${Dim}—  Code & UI hygiene${Reset}"
Write-Host " ${Dim}│${Reset}  ${Purple}•${Reset} ${White}impeccable${Reset}     ${Dim}—  UI/UX & accessibility polish${Reset}"
Write-Host " ${Dim}│${Reset}  ${Purple}•${Reset} ${White}scroll-craft${Reset}   ${Dim}—  Scroll-driven landing pages${Reset}"
Write-Host " ${Dim}│${Reset}  ${Purple}•${Reset} ${White}humanizer-id${Reset}   ${Dim}—  Natural Indonesian prose${Reset}"
Write-Host " ${Dim}│${Reset}"
Write-Host " ${Dim}└${Reset}  ${Green}Ready.${Reset} Open a new Antigravity session to apply.  ${Dim}github.com/FuzailFr${Reset}"
Write-Host ""
