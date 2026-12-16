<#
.SYNOPSIS
  Idempotently links agent-vault\skills to global AI agent skill directories on Windows.
.DESCRIPTION
  Creates directory junctions (mklink /J) from <repo>\skills to:
    - %USERPROFILE%\.agents\skills         (Universal: Antigravity, OpenCode, Codex, Cursor)
    - %USERPROFILE%\.gemini\config\skills  (Antigravity primary global path)
    - %USERPROFILE%\.claude\skills         (Claude Code)
  Any existing non-symlink/non-junction directory is backed up before linking.
#>

[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SourceSkills = [IO.Path]::GetFullPath((Join-Path $RepoRoot "skills")).TrimEnd('\')

if (-not (Test-Path -LiteralPath $SourceSkills -PathType Container)) {
    throw "Source skills directory not found: $SourceSkills"
}

$Targets = @(
    @{ Name = "Universal (.agents)";    Path = (Join-Path $env:USERPROFILE ".agents\skills") },
    @{ Name = "Antigravity (.gemini)";  Path = (Join-Path $env:USERPROFILE ".gemini\config\skills") },
    @{ Name = "Claude Code (.claude)";  Path = (Join-Path $env:USERPROFILE ".claude\skills") }
)

$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$Results = @()

foreach ($entry in $Targets) {
    $label = $entry.Name
    $target = [IO.Path]::GetFullPath($entry.Path).TrimEnd('\')
    $parent = Split-Path -Parent $target
    $backupNote = "-"
    $status = ""

    if (-not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    if (Test-Path -LiteralPath $target) {
        $item = Get-Item -LiteralPath $target -Force
        $isReparse = ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0

        if ($isReparse) {
            $rawTarget = ($item.Target | Select-Object -First 1)
            $resolved = if ($rawTarget) {
                [IO.Path]::GetFullPath(($rawTarget -replace '^\\\?\\', '')).TrimEnd('\')
            } else { "" }

            if ($resolved -ieq $SourceSkills) {
                $status = "OK (Already Linked)"
            } else {
                if ($item.PSIsContainer) {
                    cmd /c rmdir "$target" | Out-Null
                } else {
                    Remove-Item -LiteralPath $target -Force
                }
                cmd /c mklink /J "$target" "$SourceSkills" | Out-Null
                if ($LASTEXITCODE -ne 0) { throw "Failed to create junction at $target" }
                $status = "RELINKED"
            }
        } else {
            $backupPath = "$target.backup.$Timestamp"
            Move-Item -LiteralPath $target -Destination $backupPath -Force
            $backupNote = $backupPath
            cmd /c mklink /J "$target" "$SourceSkills" | Out-Null
            if ($LASTEXITCODE -ne 0) { throw "Failed to create junction at $target" }
            $status = "BACKED_UP_AND_LINKED"
        }
    } else {
        cmd /c mklink /J "$target" "$SourceSkills" | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Failed to create junction at $target" }
        $status = "LINKED"
    }

    $verifyItem = Get-Item -LiteralPath $target -Force
    $verifyTarget = ($verifyItem.Target | Select-Object -First 1)

    $Results += [PSCustomObject]@{
        Client = $label
        Status = $status
        Path   = $target
        Target = $verifyTarget
        Backup = $backupNote
    }
}

Write-Host ""
Write-Host "=== Agent Vault Windows Bootstrap Summary ===" -ForegroundColor Cyan
Write-Host "Source: $SourceSkills"
$Results | Format-Table -AutoSize

Write-Host "=== Discovered Global Skills ===" -ForegroundColor Cyan
Get-ChildItem -LiteralPath $SourceSkills -Directory | Where-Object {
    Test-Path -LiteralPath (Join-Path $_.FullName "SKILL.md")
} | ForEach-Object {
    Write-Host " - $($_.Name)"
}
Write-Host ""
