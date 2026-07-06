# Stop hook: code changed without docs/ changes -> remind Codex to run update-docs.
# This mirrors .claude/hooks/check-docs-sync.sh for Codex project-local hooks.
#
# Configure $CodeExt for the project's language set.

$ErrorActionPreference = "SilentlyContinue"

# Project-specific setting
$CodeExt = '\.(c|cc|cpp|h|hpp|cs|java|kt|go|rs|py|rb|js|jsx|ts|tsx|swift|m|mm|php|scala|xaml)$'

# Read the Stop-event JSON from stdin. If Codex already forced a continuation
# (stop_hook_active = true), don't block again -- let the turn end to avoid loops.
$stdin = ""
try { $stdin = [Console]::In.ReadToEnd() } catch { }
if (-not [string]::IsNullOrWhiteSpace($stdin)) {
    try {
        $payload = $stdin | ConvertFrom-Json
        if ($payload.stop_hook_active) { exit 0 }
    } catch { }
}

git rev-parse --is-inside-work-tree *> $null
if ($LASTEXITCODE -ne 0) { exit 0 }

$topLevel = (git rev-parse --show-toplevel 2>$null)
if ([string]::IsNullOrWhiteSpace($topLevel)) { exit 0 }
Set-Location $topLevel

$statusLines = @(git status --porcelain 2>$null)
if ($statusLines.Count -eq 0) { exit 0 }

$changedFiles = @(
    foreach ($line in $statusLines) {
        if ($line.Length -ge 4) { $line.Substring(3) }
    }
)

$codeChanged = @($changedFiles | Where-Object { $_ -match $CodeExt })
$docsChanged = @($changedFiles | Where-Object { $_ -match '(^|[\\/])docs[\\/]' })

if ($codeChanged.Count -eq 0) { exit 0 }
if ($docsChanged.Count -gt 0) { exit 0 }

$sigLines = @(
    foreach ($file in $codeChanged) {
        if ([string]::IsNullOrWhiteSpace($file)) { continue }
        $hash = (git hash-object -- "$file" 2>$null)
        if ([string]::IsNullOrWhiteSpace($hash)) { $hash = "missing" }
        "$file`:$hash"
    }
)

$sigInput = ($sigLines -join "`n")
$sig = $sigInput | git hash-object --stdin 2>$null
if ([string]::IsNullOrWhiteSpace($sig)) {
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($sigInput)
    $sig = ([System.BitConverter]::ToString($sha.ComputeHash($bytes))).Replace("-", "").ToLowerInvariant()
}

$stampDir = Join-Path $topLevel ".codex/.cache"
$stampFile = Join-Path $stampDir "docs-sync.stamp"
New-Item -ItemType Directory -Force -Path $stampDir *> $null

if ((Test-Path $stampFile) -and ((Get-Content -Raw $stampFile) -eq $sig)) {
    exit 0
}

Set-Content -Path $stampFile -Value $sig -NoNewline

[Console]::Error.WriteLine("[docs-sync] Code changed, but docs/ did not. Check whether docs must be updated.")
[Console]::Error.WriteLine("Changed code files:")
foreach ($file in $codeChanged) {
    [Console]::Error.WriteLine("  - $file")
}
[Console]::Error.WriteLine("")
[Console]::Error.WriteLine("Required procedure:")
[Console]::Error.WriteLine("  1) Re-read .claude/skills/update-docs/SKILL.md.")
[Console]::Error.WriteLine("  2) Use docs/projects/{{PROJECT}}/code/{{PROJECT}}.code.md reverse mapping.")
[Console]::Error.WriteLine("  3) If behavior/structure/contracts changed, update docs. Otherwise say docs sync is not required and why.")
[Console]::Error.WriteLine("(This reminder appears once for the same change signature.)")
exit 2
