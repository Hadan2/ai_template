# Stop hook: remind Codex to review docs sync, then prepare a commit message.
# Semantic decisions belong to update-docs / prepare-commit skills.

$ErrorActionPreference = "SilentlyContinue"
$CodeExt = '\.(c|cc|cpp|h|hpp|cs|java|kt|go|rs|py|rb|js|jsx|ts|tsx|swift|m|mm|php|scala|xaml)$'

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

$status = @(git status --porcelain 2>$null)
if ($status.Count -eq 0) { exit 0 }

$changedFiles = @(
    foreach ($line in $status) {
        if ($line.Length -ge 4) { $line.Substring(3) }
    }
)
$codeChanged = @($changedFiles | Where-Object { $_ -match $CodeExt })
$docsChanged = @($changedFiles | Where-Object { $_ -match '(^|[\\/])docs[\\/]' })

function Get-ChangeSignature([string[]]$Lines) {
    $signatureLines = @(
        foreach ($line in $Lines) {
            if ([string]::IsNullOrWhiteSpace($line)) { continue }
            $file = if ($line.Length -ge 4) { $line.Substring(3) } else { $line }
            $hash = (git hash-object -- "$file" 2>$null)
            if ([string]::IsNullOrWhiteSpace($hash)) { $hash = "missing" }
            "$line`:$hash"
        }
    )
    $inputText = ($signatureLines -join "`n")
    $value = $inputText | git hash-object --stdin 2>$null
    if (-not [string]::IsNullOrWhiteSpace($value)) { return $value }

    $sha = [System.Security.Cryptography.SHA256]::Create()
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($inputText)
    return ([System.BitConverter]::ToString($sha.ComputeHash($bytes))).Replace("-", "").ToLowerInvariant()
}

$cacheDir = Join-Path $topLevel ".codex/.cache"
New-Item -ItemType Directory -Force -Path $cacheDir *> $null
$needDocs = $false
$needCommit = $false

if ($codeChanged.Count -gt 0 -and $docsChanged.Count -eq 0) {
    $codeLines = @($status | Where-Object {
        $path = if ($_.Length -ge 4) { $_.Substring(3) } else { $_ }
        $path -match $CodeExt
    })
    $docsSig = Get-ChangeSignature $codeLines
    $docsStamp = Join-Path $cacheDir "finish-docs.stamp"
    if (-not (Test-Path $docsStamp) -or (Get-Content -Raw $docsStamp) -ne $docsSig) {
        Set-Content -Path $docsStamp -Value $docsSig -NoNewline
        $needDocs = $true
    }
}

$commitSig = Get-ChangeSignature $status
$commitStamp = Join-Path $cacheDir "finish-commit.stamp"
if (-not (Test-Path $commitStamp) -or (Get-Content -Raw $commitStamp) -ne $commitSig) {
    Set-Content -Path $commitStamp -Value $commitSig -NoNewline
    $needCommit = $true
}

if (-not $needDocs -and -not $needCommit) { exit 0 }

[Console]::Error.WriteLine("[finish-check] Review the completion workflow before ending the turn.")
if ($needDocs) {
    [Console]::Error.WriteLine("")
    [Console]::Error.WriteLine("1) Code changed without docs/ changes. Invoke `$update-docs to decide whether documentation must be updated.")
    [Console]::Error.WriteLine("   Changed code files:")
    foreach ($file in $codeChanged) { [Console]::Error.WriteLine("   - $file") }
    [Console]::Error.WriteLine("   If docs are not required, report the reason in one line.")
}
if ($needCommit) {
    [Console]::Error.WriteLine("")
    [Console]::Error.WriteLine("2) If the work is complete, invoke `$prepare-commit and propose a message for only this task's changes.")
    [Console]::Error.WriteLine("   Do not run git commit or git push.")
}
[Console]::Error.WriteLine("")
[Console]::Error.WriteLine("Handle the applicable steps in this order, then finish. Each signal appears once per change signature.")
exit 2
