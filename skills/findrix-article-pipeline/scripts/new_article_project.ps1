param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z0-9]+(?:-[a-z0-9]+)*$')]
    [string]$Slug
)

$ErrorActionPreference = 'Stop'
$articlesRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
$templateDirectory = Join-Path $articlesRoot 'system\templates'
$projectDirectory = Join-Path $articlesRoot "research\$Slug"

if (Test-Path -LiteralPath $projectDirectory) {
    throw "Article research project already exists for slug: $Slug"
}

New-Item -ItemType Directory -Path $projectDirectory | Out-Null

$files = [ordered]@{
    'research-dossier-template.md' = 'research-dossier.md'
    'notebook-research-log-template.md' = 'notebook-research-log.md'
    'outline-review-template.md' = 'outline-review.md'
    'editorial-review-template.md' = 'editorial-review.md'
    'publication-package-template.md' = 'publication-package.md'
}

foreach ($sourceName in $files.Keys) {
    Copy-Item -LiteralPath (Join-Path $templateDirectory $sourceName) -Destination (Join-Path $projectDirectory $files[$sourceName])
}

Write-Output "Created Findrix research project: $projectDirectory"
