#requires -Version 5.1
<#
.SYNOPSIS
  安装 nuwa-mends-the-sky 技能到 Agent 技能目录。
.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -Codex -Force
#>
[CmdletBinding()]
param(
    [string]$Target = (Join-Path $env:USERPROFILE '.agents\skills'),
    [switch]$Codex,
    [switch]$Force
)

$ErrorActionPreference = 'Stop'

$src = Join-Path (Split-Path $PSScriptRoot -Parent) 'nuwa-mends-the-sky'
if (-not (Test-Path $src)) { throw "找不到技能源目录: $src" }

function Install-Skill([string]$base) {
    if (-not (Test-Path $base)) { New-Item -ItemType Directory -Force -Path $base | Out-Null }
    $dst = Join-Path $base 'nuwa-mends-the-sky'
    if (Test-Path $dst) {
        if (-not $Force) {
            $answer = Read-Host "目标已存在: $dst。覆盖? (y/N)"
            if ($answer -notmatch '^(y|Y)') { Write-Host "已跳过 $dst"; return }
        }
        Remove-Item $dst -Recurse -Force
    }
    Copy-Item $src $dst -Recurse -Force
    Write-Host "[OK] 已安装: $dst" -ForegroundColor Green
}

Install-Skill $Target
if ($Codex) { Install-Skill (Join-Path $env:USERPROFILE '.codex\skills') }

Write-Host "重启 Agent 或新开会话后生效。验证: 使用 \$nuwa-mends-the-sky 帮我准备期末复习" -ForegroundColor Cyan
