<#
.SYNOPSIS
    Installs the shared Cursor design rule into every git repository under a root folder.

.DESCRIPTION
    Copies design/design.mdc into <repo>/.cursor/rules/design.mdc for each repository
    found directly under -ReposRoot. Shows what it will do and asks for confirmation
    before writing anything.

    It only ever creates .cursor/rules/ and writes design.mdc. It never touches source
    files, never deletes anything, and never modifies design-dna/.

.PARAMETER ReposRoot
    Folder containing your repositories. Defaults to C:\Users\adria\Repos.

.PARAMETER Force
    Skip the confirmation prompt.

.EXAMPLE
    .\install.ps1

.EXAMPLE
    .\install.ps1 -ReposRoot "D:\Code" -Force
#>

param(
    [string]$ReposRoot = "C:\Users\adria\Repos",
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$source = Join-Path $PSScriptRoot "design\design.mdc"

if (-not (Test-Path $source)) {
    Write-Host "Kan de bron niet vinden: $source" -ForegroundColor Red
    Write-Host "Draai dit script vanuit de my-standards map."
    exit 1
}

if (-not (Test-Path $ReposRoot)) {
    Write-Host "Kan de repos-map niet vinden: $ReposRoot" -ForegroundColor Red
    exit 1
}

$sourceHash = (Get-FileHash $source -Algorithm SHA256).Hash
$selfName = Split-Path $PSScriptRoot -Leaf

# Find every folder directly under the root that is a git repository.
$repos = Get-ChildItem -Path $ReposRoot -Directory |
    Where-Object { Test-Path (Join-Path $_.FullName ".git") } |
    Where-Object { $_.Name -ne $selfName } |
    Sort-Object Name

if ($repos.Count -eq 0) {
    Write-Host "Geen git-repositories gevonden in $ReposRoot" -ForegroundColor Yellow
    exit 0
}

# Work out what would happen to each one, before changing anything.
$plan = foreach ($repo in $repos) {
    $target = Join-Path $repo.FullName ".cursor\rules\design.mdc"
    $hasDna = Test-Path (Join-Path $repo.FullName "design-dna\DESIGN-DNA.md")

    $status = if (-not (Test-Path $target)) {
        "nieuw"
    } elseif ((Get-FileHash $target -Algorithm SHA256).Hash -eq $sourceHash) {
        "ongewijzigd"
    } else {
        "bijwerken"
    }

    [PSCustomObject]@{
        Repo   = $repo.Name
        Status = $status
        DNA    = if ($hasDna) { "ja" } else { "nee" }
        Target = $target
    }
}

Write-Host ""
Write-Host "Bron:  $source"
Write-Host "Doel:  $ReposRoot\<repo>\.cursor\rules\design.mdc"
Write-Host ""
$plan | Format-Table Repo, Status, @{Label = "design-dna"; Expression = { $_.DNA } } -AutoSize

$todo = $plan | Where-Object { $_.Status -ne "ongewijzigd" }

if ($todo.Count -eq 0) {
    Write-Host "Alles staat al bij, er valt niets te doen." -ForegroundColor Green
    exit 0
}

Write-Host "Te schrijven: $($todo.Count) van $($plan.Count) repositories."
Write-Host "Er wordt alleen .cursor\rules\design.mdc aangemaakt of overschreven." -ForegroundColor DarkGray
Write-Host ""

if (-not $Force) {
    $answer = Read-Host "Doorgaan? (j/n)"
    if ($answer -notmatch '^[jJyY]') {
        Write-Host "Afgebroken, er is niets gewijzigd." -ForegroundColor Yellow
        exit 0
    }
}

$written = 0
foreach ($item in $todo) {
    $rulesDir = Split-Path $item.Target -Parent
    if (-not (Test-Path $rulesDir)) {
        New-Item -ItemType Directory -Path $rulesDir -Force | Out-Null
    }
    Copy-Item -Path $source -Destination $item.Target -Force
    Write-Host "  $($item.Status.PadRight(12)) $($item.Repo)" -ForegroundColor Green
    $written++
}

Write-Host ""
Write-Host "Klaar. $written repositories bijgewerkt." -ForegroundColor Green
Write-Host ""
Write-Host "Let op: .cursor\rules\design.mdc is een gegenereerd bestand." -ForegroundColor DarkGray
Write-Host "Bewerk de kopieen niet. Pas de bron aan en draai dit script opnieuw." -ForegroundColor DarkGray
Write-Host "Vergeet niet de nieuwe bestanden per project te committen." -ForegroundColor DarkGray
