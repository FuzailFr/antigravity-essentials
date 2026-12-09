$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$Esc = [char]27
$Reset  = "$Esc[0m"
$Bold   = "$Esc[1m"
$Dim    = "$Esc[2m"
$Cyan   = "$Esc[36m"
$Sky    = "$Esc[96m"
$Green  = "$Esc[32m"
$White  = "$Esc[97m"
$Red    = "$Esc[31m"

$RepoUrl   = "https://github.com/FuzailFr/antigravity-essentials.git"
$TargetDir = if ($env:AGY_INSTALL_DIR) { $env:AGY_INSTALL_DIR } else { Join-Path $env:USERPROFILE ".gemini\config\plugins\antigravity-essentials" }
$DisplayPath = $TargetDir.Replace($env:USERPROFILE, "~").Replace("\", "/")

function Show-Header {
    Write-Host ""
    Write-Host "  ${Bold}${Cyan}ANTIGRAVITY ESSENTIALS${Reset}  ${Dim}v1.2.0${Reset}"
    Write-Host "  ${Dim}Developer powerpack by github.com/FuzailFr${Reset}"
    Write-Host ""
    Write-Host " ${Dim}$([char]0x250C)${Reset}  ${Bold}${White}Setup${Reset}"
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host " ${Red}$([char]0x2717)${Reset} Git not found. Install Git first: https://git-scm.com"
    exit 1
}

Show-Header

$ParentDir = Split-Path -Parent $TargetDir
if (-not (Test-Path $ParentDir)) {
    New-Item -ItemType Directory -Path $ParentDir -Force | Out-Null
}

if (Test-Path (Join-Path $TargetDir ".git")) {
    git -C $TargetDir pull --ff-only --quiet
    if ($LASTEXITCODE -ne 0) { throw "Failed to update existing repository." }
    Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Green}$([char]0x2713)${Reset} Updated repository at ${Cyan}$DisplayPath${Reset}"
} elseif (Test-Path $TargetDir) {
    Remove-Item -Path $TargetDir -Recurse -Force
    git clone --quiet $RepoUrl $TargetDir
    if ($LASTEXITCODE -ne 0) { throw "Failed to clone repository." }
    Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Green}$([char]0x2713)${Reset} Cloned repository to ${Cyan}$DisplayPath${Reset}"
} else {
    git clone --quiet $RepoUrl $TargetDir
    if ($LASTEXITCODE -ne 0) { throw "Failed to clone repository." }
    Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Green}$([char]0x2713)${Reset} Cloned repository to ${Cyan}$DisplayPath${Reset}"
}

$ManifestPath = Join-Path $TargetDir "plugin.json"
$SkillsDir    = Join-Path $TargetDir "skills"
$TemplatesDir = Join-Path $TargetDir "templates"

if (-not (Test-Path $ManifestPath) -or -not (Test-Path $SkillsDir) -or -not (Test-Path $TemplatesDir)) {
    Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Red}$([char]0x2717)${Reset} Manifest verification failed."
    exit 1
}

$SkillCount    = (Get-ChildItem -Path $SkillsDir -Directory).Count
$TemplateCount = (Get-ChildItem -Path $TemplatesDir -File).Count

$GeminiDir  = if ($env:GEMINI_CONFIG_DIR) { $env:GEMINI_CONFIG_DIR } else { Join-Path $env:USERPROFILE ".gemini" }
$GeminiMd   = Join-Path $GeminiDir "GEMINI.md"
$ClaudeTpl  = Join-Path $TemplatesDir "CLAUDE.md"
if (-not (Test-Path $GeminiDir)) { New-Item -ItemType Directory -Path $GeminiDir -Force | Out-Null }
$BaseRules  = Get-Content -Path $ClaudeTpl -Raw -Encoding UTF8
$SkillHint  = "`n## Modular Skills (On-Demand)`nFor specialized tasks, read ``$DisplayPath/skills/<skill-name>/SKILL.md`` (e.g. ``jagoan``, ``ui-ux-pro-max``, ``ponytail``, ``impeccable``, ``scroll-craft``, ``humanizer-indonesia``).`n"
[System.IO.File]::WriteAllText($GeminiMd, ($BaseRules.TrimEnd() + "`n" + $SkillHint), [System.Text.UTF8Encoding]::new($false))
$GeminiDisplay = $GeminiMd.Replace($env:USERPROFILE, "~").Replace("\", "/")

$OpenCodeDir   = if ($env:OPENCODE_CONFIG_DIR) { $env:OPENCODE_CONFIG_DIR } else { Join-Path $env:USERPROFILE ".config\opencode" }
$OpenCodeMd    = Join-Path $OpenCodeDir "AGENTS.md"
$OpenCodeSkills = Join-Path $OpenCodeDir "skills"
if (-not (Test-Path $OpenCodeSkills)) { New-Item -ItemType Directory -Path $OpenCodeSkills -Force | Out-Null }
[System.IO.File]::WriteAllText($OpenCodeMd, $BaseRules, [System.Text.UTF8Encoding]::new($false))
Copy-Item -Path (Join-Path $SkillsDir "*") -Destination $OpenCodeSkills -Recurse -Force
$OpenCodeDisplay = $OpenCodeDir.Replace($env:USERPROFILE, "~").Replace("\", "/")

$ClaudeDir      = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $env:USERPROFILE ".claude" }
$ClaudeMd       = Join-Path $ClaudeDir "CLAUDE.md"
$ClaudeSkills   = Join-Path $ClaudeDir "skills"
if (-not (Test-Path $ClaudeSkills)) { New-Item -ItemType Directory -Path $ClaudeSkills -Force | Out-Null }
[System.IO.File]::WriteAllText($ClaudeMd, $BaseRules, [System.Text.UTF8Encoding]::new($false))
Copy-Item -Path (Join-Path $SkillsDir "*") -Destination $ClaudeSkills -Recurse -Force
$ClaudeDisplay  = $ClaudeDir.Replace($env:USERPROFILE, "~").Replace("\", "/")

$CodexDir       = if ($env:CODEX_CONFIG_DIR) { $env:CODEX_CONFIG_DIR } else { Join-Path $env:USERPROFILE ".codex" }
$CodexMd        = Join-Path $CodexDir "AGENTS.md"
$AgentsSkills   = if ($env:AGENTS_SKILLS_DIR) { $env:AGENTS_SKILLS_DIR } else { Join-Path $env:USERPROFILE ".agents\skills" }
if (-not (Test-Path $CodexDir)) { New-Item -ItemType Directory -Path $CodexDir -Force | Out-Null }
if (-not (Test-Path $AgentsSkills)) { New-Item -ItemType Directory -Path $AgentsSkills -Force | Out-Null }
[System.IO.File]::WriteAllText($CodexMd, $BaseRules, [System.Text.UTF8Encoding]::new($false))
Copy-Item -Path (Join-Path $SkillsDir "*") -Destination $AgentsSkills -Recurse -Force
$CodexDisplay   = $CodexDir.Replace($env:USERPROFILE, "~").Replace("\", "/")

Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Green}$([char]0x2713)${Reset} Verified ${White}$SkillCount${Reset} skill modules & ${White}$TemplateCount${Reset} multi-platform templates"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Green}$([char]0x2713)${Reset} Configured Gemini CLI  at ${Cyan}$GeminiDisplay${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Green}$([char]0x2713)${Reset} Configured OpenCode    at ${Cyan}$OpenCodeDisplay${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Green}$([char]0x2713)${Reset} Configured Claude Code at ${Cyan}$ClaudeDisplay${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Green}$([char]0x2713)${Reset} Configured Codex CLI   at ${Cyan}$CodexDisplay${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}"
Write-Host " ${Dim}$([char]0x251C)${Reset}  ${Bold}${White}Loaded Modules${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Sky}$([char]0x2022)${Reset} ${White}jagoan v2.1${Reset}    ${Dim}$([char]0x2014)  Full-stack, security audit, ML & git${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Sky}$([char]0x2022)${Reset} ${White}ponytail${Reset}       ${Dim}$([char]0x2014)  YAGNI & pragmatic review${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Sky}$([char]0x2022)${Reset} ${White}anti-slop${Reset}      ${Dim}$([char]0x2014)  Code & UI hygiene${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Sky}$([char]0x2022)${Reset} ${White}impeccable${Reset}     ${Dim}$([char]0x2014)  UI/UX & accessibility polish${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Sky}$([char]0x2022)${Reset} ${White}ui-ux-pro-max${Reset}  ${Dim}$([char]0x2014)  Searchable design system generator${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Sky}$([char]0x2022)${Reset} ${White}scroll-craft${Reset}   ${Dim}$([char]0x2014)  Scroll-driven landing pages${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}  ${Sky}$([char]0x2022)${Reset} ${White}humanizer-id${Reset}   ${Dim}$([char]0x2014)  Natural Indonesian prose${Reset}"
Write-Host " ${Dim}$([char]0x2502)${Reset}"
Write-Host " ${Dim}$([char]0x2514)${Reset}  ${Green}Ready.${Reset} Open a new Antigravity session to apply.  ${Dim}github.com/FuzailFr${Reset}"
Write-Host ""
