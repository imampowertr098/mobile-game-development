<#
.SYNOPSIS
    games/_template sablonunu kopyalayarak yeni bir mobil oyun projesi olusturur.
.EXAMPLE
    .\tools\scripts\new-game.ps1 -Slug "tap-tower" -Title "Tap Tower"
#>
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z0-9]+(-[a-z0-9]+)*$')]
    [string]$Slug,

    [Parameter(Mandatory = $true)]
    [string]$Title,

    [string]$Engine = "Godot 4 (GDScript)"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Resolve-Path (Join-Path $PSScriptRoot "..\..")
$TemplateDir = Join-Path $RepoRoot "games\_template"
$TargetDir = Join-Path $RepoRoot "games\$Slug"

if (-not (Test-Path $TemplateDir)) {
    throw "Sablon klasoru bulunamadi: $TemplateDir"
}

if (Test-Path $TargetDir) {
    throw "Hedef oyun klasoru zaten var: $TargetDir"
}

Copy-Item -Path $TemplateDir -Destination $TargetDir -Recurse -Force

$Today = Get-Date -Format "yyyy-MM-dd"
$FilesToPatch = @(
    (Join-Path $TargetDir "README.md"),
    (Join-Path $TargetDir "docs\GDD.md"),
    (Join-Path $TargetDir "docs\CHANGELOG.md"),
    (Join-Path $TargetDir "docs\release-checklist.md"),
    (Join-Path $TargetDir "store\listing.md")
)

foreach ($file in $FilesToPatch) {
    if (Test-Path $file) {
        $content = Get-Content -Path $file -Raw -Encoding UTF8
        $content = $content.Replace("[Oyun Adı]", $Title)
        $content = $content.Replace("[oyun-slug]", $Slug)
        $content = $content.Replace("[Godot 4 / HTML5 Canvas + Capacitor / Diğer]", $Engine)
        $content = $content.Replace("YYYY-MM-DD", $Today)
        [System.IO.File]::WriteAllText($file, $content, [System.Text.UTF8Encoding]::new($false))
    }
}

Write-Host "Yeni oyun olusturuldu: $TargetDir" -ForegroundColor Green
Write-Host "Siradaki adim: studio/roadmap.md tablosuna '$Title' ($Slug) satirini ekleyin ve docs/GDD.md dosyasini doldurun."
