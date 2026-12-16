<#
.SYNOPSIS
    Applies a delivered fix set on top of this repository.

.DESCRIPTION
    A fix set is a folder holding:
      files\      replacement files that mirror the repository layout, so
                  files\lib\core\errors\failure_mapper.dart replaces
                  <Repo>\lib\core\errors\failure_mapper.dart
      remove.txt  repository-relative paths to delete, one per line,
                  '#' starts a comment (optional)

    The script copies and deletes only. It never runs git, never commits and
    never pushes, so everything it does is visible in `git status` and easy to
    review or undo with `git checkout -- .`.

.PARAMETER Source
    Folder holding the fix set (the one that contains files\).

.PARAMETER Repo
    Repository root to patch. Defaults to the nearest folder at or above this
    script that contains pubspec.yaml, which covers both "apply.ps1 replaced in
    the repository" and "fix set unzipped inside the repository".

.EXAMPLE
    .\apply.ps1 -Source .\fixes\flutter_ai_app

.EXAMPLE
    .\apply.ps1 -Source .\fixes\flutter_ai_app -WhatIf
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$Source = '.\fixes',
    [string]$Repo = ''
)

$ErrorActionPreference = 'Stop'

function Get-FullPath {
    param([string]$Path, [string]$Description)
    if (-not (Test-Path -LiteralPath $Path)) {
        throw "$Description not found: $Path"
    }
    return (Resolve-Path -LiteralPath $Path).ProviderPath
}

function Find-RepoRoot {
    param([string]$Start)
    $dir = Get-Item -LiteralPath $Start
    while ($null -ne $dir) {
        if (Test-Path -LiteralPath (Join-Path $dir.FullName 'pubspec.yaml')) {
            return $dir.FullName
        }
        $dir = $dir.Parent
    }
    return $null
}

$Source = Get-FullPath -Path $Source -Description 'Fix set folder'

if ($Repo -eq '') {
    $Repo = Find-RepoRoot -Start $PSScriptRoot
    if ($null -eq $Repo) {
        throw "Could not find pubspec.yaml at or above $PSScriptRoot. Pass -Repo <repository root>."
    }
}
else {
    $Repo = Get-FullPath -Path $Repo -Description 'Repository root'
}

if (-not (Test-Path -LiteralPath (Join-Path $Repo 'pubspec.yaml'))) {
    throw "$Repo does not look like a Flutter project: pubspec.yaml is missing. Pass -Repo."
}

Write-Host "fix set : $Source"
Write-Host "repo    : $Repo"
Write-Host ''

$repoPrefix = $Repo.TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
if ($Source.StartsWith($repoPrefix)) {
    Write-Warning ("The fix set sits inside the repository. 'flutter analyze' then " +
        'reports the delivered copies as duplicate sources, so delete the fix ' +
        'folder before analyzing, or keep it outside the repository and pass -Repo.')
}

$filesRoot = Join-Path $Source 'files'
if (-not (Test-Path -LiteralPath $filesRoot)) {
    throw "The fix set has no 'files' folder: $filesRoot"
}

$filesRoot = (Resolve-Path -LiteralPath $filesRoot).ProviderPath
$prefix = $filesRoot.TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar

$replaced = 0
$added = 0
$deleted = 0
$alreadyGone = 0

# -Force so dot files such as .gitignore are not skipped.
Get-ChildItem -LiteralPath $filesRoot -Recurse -File -Force | ForEach-Object {
    $relative = $_.FullName.Substring($prefix.Length)
    $target = Join-Path $Repo $relative

    if (-not $PSCmdlet.ShouldProcess($relative, 'replace')) {
        return
    }

    $targetDir = Split-Path -Parent $target
    if (-not (Test-Path -LiteralPath $targetDir)) {
        New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
    }

    $existed = Test-Path -LiteralPath $target
    Copy-Item -LiteralPath $_.FullName -Destination $target -Force

    if ($existed) {
        $script:replaced++
    }
    else {
        $script:added++
        Write-Host "added    $relative"
    }
}

$removeList = Join-Path $Source 'remove.txt'
if (Test-Path -LiteralPath $removeList) {
    foreach ($line in Get-Content -LiteralPath $removeList) {
        $relative = $line.Trim()
        if ($relative -eq '' -or $relative.StartsWith('#')) {
            continue
        }

        $target = Join-Path $Repo $relative

        if (-not (Test-Path -LiteralPath $target)) {
            Write-Host "gone     $relative (already absent)"
            $alreadyGone++
            continue
        }

        if ($PSCmdlet.ShouldProcess($relative, 'delete')) {
            Remove-Item -LiteralPath $target -Force
            $deleted++
            Write-Host "deleted  $relative"
        }
    }
}

Write-Host ''
Write-Host "replaced $replaced, added $added, deleted $deleted, already absent $alreadyGone"
Write-Host 'Nothing was committed. Next: flutter pub get; flutter analyze; flutter test'
