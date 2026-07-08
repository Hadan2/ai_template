# Stop hook: uncommitted changes -> remind Codex to suggest commit messages.
# This mirrors .claude/hooks/suggest-commit.sh for Codex project-local hooks.

$ErrorActionPreference = "SilentlyContinue"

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

# Include untracked files so newly-created docs or source files are not omitted
# from the commit suggestion. Repositories should use .gitignore for noisy
# generated artifacts and logs.
$changed = @(git status --porcelain 2>$null)
if ($changed.Count -eq 0) { exit 0 }

$sigLines = @(
    foreach ($line in $changed) {
        if ([string]::IsNullOrWhiteSpace($line)) { continue }
        $file = if ($line.Length -ge 4) { $line.Substring(3) } else { $line }
        $hash = (git hash-object -- "$file" 2>$null)
        if ([string]::IsNullOrWhiteSpace($hash)) { $hash = "missing" }
        "$line`:$hash"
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
$stampFile = Join-Path $stampDir "suggest-commit.stamp"
New-Item -ItemType Directory -Force -Path $stampDir *> $null

if ((Test-Path $stampFile) -and ((Get-Content -Raw $stampFile) -eq $sig)) {
    exit 0
}

Set-Content -Path $stampFile -Value $sig -NoNewline

[Console]::Error.WriteLine("[suggest-commit] There are $($changed.Count) uncommitted changes. If the work is complete, suggest commit messages.")
[Console]::Error.WriteLine("Changed files:")
foreach ($line in $changed) {
    [Console]::Error.WriteLine("  $line")
}
[Console]::Error.WriteLine("")
[Console]::Error.WriteLine("Required procedure:")
[Console]::Error.WriteLine("  1) Do not run git commit. The AI only proposes commit messages.")
[Console]::Error.WriteLine("  2) Re-read .claude/rules/commit-convention.md now and use only that format.")
[Console]::Error.WriteLine("  3) If this looks like external ticket/history work, ask the user for the history id/title first.")
[Console]::Error.WriteLine("  4) Provide a complete copy-pasteable code block: [classification] title, blank line, file sections.")
[Console]::Error.WriteLine("  5) If concerns are mixed, split by concern and suggest separate commits.")
[Console]::Error.WriteLine("(This reminder appears once for the same change signature.)")
exit 2
