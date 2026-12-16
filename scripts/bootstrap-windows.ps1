<#
.SYNOPSIS
  Idempotently links agent-vault skills + agents and compiles mcp/registry.json
  into Antigravity, Claude Code, and OpenCode configs on Windows.
#>

[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

$RepoRoot     = Split-Path -Parent $PSScriptRoot
$SourceSkills = [IO.Path]::GetFullPath((Join-Path $RepoRoot "skills")).TrimEnd('\')
$SourceAgents = [IO.Path]::GetFullPath((Join-Path $RepoRoot "agents")).TrimEnd('\')
$RegistryPath = Join-Path $RepoRoot "mcp\registry.json"
$EnvFilePath  = Join-Path $RepoRoot ".env"

if (-not (Test-Path -LiteralPath $SourceSkills -PathType Container)) {
    throw "Source skills directory not found: $SourceSkills"
}
if (-not (Test-Path -LiteralPath $SourceAgents -PathType Container)) {
    throw "Source agents directory not found: $SourceAgents"
}
if (-not (Test-Path -LiteralPath $RegistryPath -PathType Leaf)) {
    throw "MCP registry not found: $RegistryPath"
}

$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

function Sync-DirectoryJunction {
    param(
        [string]$SourceDir,
        [array]$Targets
    )

    $results = @()
    foreach ($entry in $Targets) {
        $label      = $entry.Name
        $target     = [IO.Path]::GetFullPath($entry.Path).TrimEnd('\')
        $parent     = Split-Path -Parent $target
        $backupNote = "-"
        $status     = ""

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

                if ($resolved -ieq $SourceDir) {
                    $status = "OK (Already Linked)"
                } else {
                    if ($item.PSIsContainer) { cmd /c rmdir "$target" | Out-Null }
                    else { Remove-Item -LiteralPath $target -Force }
                    cmd /c mklink /J "$target" "$SourceDir" | Out-Null
                    if ($LASTEXITCODE -ne 0) { throw "Failed to create junction at $target" }
                    $status = "RELINKED"
                }
            } else {
                $backupPath = "$target.backup.$Timestamp"
                Move-Item -LiteralPath $target -Destination $backupPath -Force
                $backupNote = $backupPath
                cmd /c mklink /J "$target" "$SourceDir" | Out-Null
                if ($LASTEXITCODE -ne 0) { throw "Failed to create junction at $target" }
                $status = "BACKED_UP_AND_LINKED"
            }
        } else {
            cmd /c mklink /J "$target" "$SourceDir" | Out-Null
            if ($LASTEXITCODE -ne 0) { throw "Failed to create junction at $target" }
            $status = "LINKED"
        }

        $verifyItem = Get-Item -LiteralPath $target -Force
        $results += [PSCustomObject]@{
            Client = $label
            Status = $status
            Path   = $target
            Target = ($verifyItem.Target | Select-Object -First 1)
            Backup = $backupNote
        }
    }
    return $results
}

# 1. Link Global Skill & Agent Directories (Junctions)
$SkillTargets = @(
    @{ Name = "Universal (.agents)";   Path = (Join-Path $env:USERPROFILE ".agents\skills") },
    @{ Name = "Antigravity (.gemini)"; Path = (Join-Path $env:USERPROFILE ".gemini\config\skills") },
    @{ Name = "Claude Code (.claude)"; Path = (Join-Path $env:USERPROFILE ".claude\skills") }
)

$AgentTargets = @(
    @{ Name = "Antigravity (.gemini)"; Path = (Join-Path $env:USERPROFILE ".gemini\config\agents") },
    @{ Name = "Claude Code (.claude)"; Path = (Join-Path $env:USERPROFILE ".claude\agents") },
    @{ Name = "OpenCode (.config)";    Path = (Join-Path $env:USERPROFILE ".config\opencode\agent") }
)

$SkillResults = Sync-DirectoryJunction -SourceDir $SourceSkills -Targets $SkillTargets
$AgentResults = Sync-DirectoryJunction -SourceDir $SourceAgents -Targets $AgentTargets

# 2. Load Environment Variables (OS env takes precedence, fallback to local .env)
$EnvMap = @{}
if (Test-Path -LiteralPath $EnvFilePath -PathType Leaf) {
    foreach ($line in Get-Content -LiteralPath $EnvFilePath -Encoding UTF8) {
        $trimmed = $line.Trim()
        if (-not $trimmed -or $trimmed.StartsWith("#")) { continue }
        $eqIdx = $trimmed.IndexOf("=")
        if ($eqIdx -gt 0) {
            $k = $trimmed.Substring(0, $eqIdx).Trim()
            $v = $trimmed.Substring($eqIdx + 1).Trim().Trim('"').Trim("'")
            if ($k) { $EnvMap[$k] = $v }
        }
    }
}

function Resolve-Placeholders {
    param([string]$InputText, [ref]$MissingVars)
    if ([string]::IsNullOrEmpty($InputText)) { return $InputText }
    return [regex]::Replace($InputText, '\$\{([A-Za-z_][A-Za-z0-9_]*)\}', {
        param($m)
        $varName = $m.Groups[1].Value
        $osVal = [Environment]::GetEnvironmentVariable($varName)
        if (-not [string]::IsNullOrEmpty($osVal)) { return $osVal }
        if ($EnvMap.ContainsKey($varName) -and -not [string]::IsNullOrEmpty($EnvMap[$varName])) {
            return $EnvMap[$varName]
        }
        $MissingVars.Value += $varName
        return $m.Value
    })
}

function Convert-ToHashtable {
    param($Obj)
    if ($null -eq $Obj) { return $null }
    if ($Obj -is [System.Collections.IDictionary]) {
        $ht = [ordered]@{}
        foreach ($k in $Obj.Keys) { $ht[$k] = Convert-ToHashtable $Obj[$k] }
        return $ht
    }
    if ($Obj -is [PSCustomObject]) {
        $ht = [ordered]@{}
        foreach ($p in $Obj.PSObject.Properties) { $ht[$p.Name] = Convert-ToHashtable $p.Value }
        return $ht
    }
    if ($Obj -is [System.Collections.IEnumerable] -and -not ($Obj -is [string])) {
        $arr = @()
        foreach ($item in $Obj) { $arr += ,(Convert-ToHashtable $item) }
        return ,$arr
    }
    return $Obj
}

function Read-JsonHashtable {
    param([string]$FilePath)
    if (-not (Test-Path -LiteralPath $FilePath -PathType Leaf)) { return @{} }
    $raw = [IO.File]::ReadAllText($FilePath, [Text.UTF8Encoding]::new($false)).Trim()
    if ([string]::IsNullOrWhiteSpace($raw)) { return @{} }
    return (Convert-ToHashtable ($raw | ConvertFrom-Json))
}

function Write-JsonUtf8NoBom {
    param([string]$FilePath, $Data)
    $parent = Split-Path -Parent $FilePath
    if (-not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    $json = $Data | ConvertTo-Json -Depth 12
    [IO.File]::WriteAllText($FilePath, $json + "`n", [Text.UTF8Encoding]::new($false))
}

# 3. Compile mcp/registry.json into Antigravity, Claude Code, and OpenCode
$Registry = Read-JsonHashtable -FilePath $RegistryPath
$RegistryServers = $Registry["mcpServers"]

$AntigravityPath = Join-Path $env:USERPROFILE ".gemini\config\mcp_config.json"
$ClaudePath      = Join-Path $env:USERPROFILE ".claude.json"
$OpenCodePath    = Join-Path $env:USERPROFILE ".config\opencode\opencode.json"

$AntigravityCfg = Read-JsonHashtable -FilePath $AntigravityPath
if (-not $AntigravityCfg.Contains("mcpServers") -or -not ($AntigravityCfg["mcpServers"] -is [System.Collections.IDictionary])) {
    $AntigravityCfg["mcpServers"] = [ordered]@{}
}

$ClaudeCfg = Read-JsonHashtable -FilePath $ClaudePath
if (-not $ClaudeCfg.Contains("mcpServers") -or -not ($ClaudeCfg["mcpServers"] -is [System.Collections.IDictionary])) {
    $ClaudeCfg["mcpServers"] = [ordered]@{}
}

$OpenCodeCfg = Read-JsonHashtable -FilePath $OpenCodePath
if (-not $OpenCodeCfg.Contains("`$schema")) {
    $OpenCodeCfg["`$schema"] = "https://opencode.ai/config.json"
}
if (-not $OpenCodeCfg.Contains("mcp") -or -not ($OpenCodeCfg["mcp"] -is [System.Collections.IDictionary])) {
    $OpenCodeCfg["mcp"] = [ordered]@{}
}

$McpSummary = @()

foreach ($name in $RegistryServers.Keys) {
    $spec = $RegistryServers[$name]
    $type = $spec["type"]
    $enabled = [bool]$spec["enabledByDefault"]
    $missing = @()

    if ($type -eq "http") {
        $url = Resolve-Placeholders -InputText $spec["url"] -MissingVars ([ref]$missing)
        $headers = [ordered]@{}
        if ($spec.Contains("headers") -and $spec["headers"]) {
            foreach ($hk in $spec["headers"].Keys) {
                $headers[$hk] = Resolve-Placeholders -InputText ([string]$spec["headers"][$hk]) -MissingVars ([ref]$missing)
            }
        }

        $agEntry = [ordered]@{ "serverUrl" = $url }
        if ($headers.Count -gt 0) { $agEntry["headers"] = $headers }
        if (-not $enabled) { $agEntry["disabled"] = $true }
        $AntigravityCfg["mcpServers"][$name] = $agEntry

        if ($enabled -and $missing.Count -eq 0) {
            $ccEntry = [ordered]@{ "type" = "http"; "url" = $url }
            if ($headers.Count -gt 0) { $ccEntry["headers"] = $headers }
            $ClaudeCfg["mcpServers"][$name] = $ccEntry
        } elseif ($ClaudeCfg["mcpServers"].Contains($name)) {
            $ClaudeCfg["mcpServers"].Remove($name)
        }

        $ocEntry = [ordered]@{ "type" = "remote"; "url" = $url; "enabled" = ($enabled -and $missing.Count -eq 0) }
        if ($headers.Count -gt 0) { $ocEntry["headers"] = $headers }
        $OpenCodeCfg["mcp"][$name] = $ocEntry
    }
    elseif ($type -eq "stdio") {
        $rawCmd = Resolve-Placeholders -InputText ([string]$spec["command"]) -MissingVars ([ref]$missing)
        $rawArgs = @()
        if ($spec.Contains("args") -and $spec["args"]) {
            foreach ($a in $spec["args"]) {
                $rawArgs += (Resolve-Placeholders -InputText ([string]$a) -MissingVars ([ref]$missing))
            }
        }

        if ($rawCmd -ieq "npx") {
            $winCmd = "cmd"
            $winArgs = @("/c", "npx") + $rawArgs
        } else {
            $winCmd = $rawCmd
            $winArgs = $rawArgs
        }

        $envBlock = [ordered]@{}
        if ($spec.Contains("env") -and $spec["env"]) {
            foreach ($ek in $spec["env"].Keys) {
                $envBlock[$ek] = Resolve-Placeholders -InputText ([string]$spec["env"][$ek]) -MissingVars ([ref]$missing)
            }
        }

        $agEntry = [ordered]@{ "command" = $winCmd; "args" = $winArgs }
        if ($envBlock.Count -gt 0) { $agEntry["env"] = $envBlock }
        if (-not $enabled) { $agEntry["disabled"] = $true }
        $AntigravityCfg["mcpServers"][$name] = $agEntry

        if ($enabled -and $missing.Count -eq 0) {
            $ccEntry = [ordered]@{ "type" = "stdio"; "command" = $winCmd; "args" = $winArgs }
            if ($envBlock.Count -gt 0) { $ccEntry["env"] = $envBlock }
            $ClaudeCfg["mcpServers"][$name] = $ccEntry
        } elseif ($ClaudeCfg["mcpServers"].Contains($name)) {
            $ClaudeCfg["mcpServers"].Remove($name)
        }

        $ocEntry = [ordered]@{ "type" = "local"; "command" = @($winCmd) + $winArgs; "enabled" = ($enabled -and $missing.Count -eq 0) }
        if ($envBlock.Count -gt 0) { $ocEntry["environment"] = $envBlock }
        $OpenCodeCfg["mcp"][$name] = $ocEntry
    }

    $stateLabel = if (-not $enabled) { "DISABLED" } elseif ($missing.Count -gt 0) { "MISSING_ENV ($($missing -join ', '))" } else { "ENABLED" }
    $McpSummary += [PSCustomObject]@{
        Server = $name
        Type   = $type
        State  = $stateLabel
    }
}

Write-JsonUtf8NoBom -FilePath $AntigravityPath -Data $AntigravityCfg
Write-JsonUtf8NoBom -FilePath $ClaudePath -Data $ClaudeCfg
Write-JsonUtf8NoBom -FilePath $OpenCodePath -Data $OpenCodeCfg

Write-Host ""
Write-Host "=== Agent Vault Windows Bootstrap: Skills ===" -ForegroundColor Cyan
Write-Host "Source: $SourceSkills"
$SkillResults | Format-Table -AutoSize

Write-Host "=== Discovered Global Skills ===" -ForegroundColor Cyan
Get-ChildItem -LiteralPath $SourceSkills -Directory | Where-Object {
    Test-Path -LiteralPath (Join-Path $_.FullName "SKILL.md")
} | ForEach-Object { Write-Host " - $($_.Name)" }

Write-Host ""
Write-Host "=== Agent Vault Windows Bootstrap: Subagents ===" -ForegroundColor Cyan
Write-Host "Source: $SourceAgents"
$AgentResults | Format-Table -AutoSize

Write-Host "=== Discovered Global Subagents ===" -ForegroundColor Cyan
Get-ChildItem -LiteralPath $SourceAgents -Filter "*.md" -File | Sort-Object Name | ForEach-Object {
    Write-Host " - @$($_.BaseName)"
}

Write-Host ""
Write-Host "=== Agent Vault Windows Bootstrap: MCP Servers ===" -ForegroundColor Cyan
$McpSummary | Format-Table -AutoSize
Write-Host "Synced configs:"
Write-Host " - Antigravity : $AntigravityPath"
Write-Host " - Claude Code : $ClaudePath"
Write-Host " - OpenCode    : $OpenCodePath"
Write-Host ""
