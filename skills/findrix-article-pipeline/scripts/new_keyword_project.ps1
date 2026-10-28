param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z0-9]+(?:-[a-z0-9]+)*$')]
    [string]$Slug
)

$ErrorActionPreference = 'Stop'
$articlesRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
$templatePath = Join-Path $articlesRoot 'system\templates\keyword-brief-template.md'
$topicPath = Join-Path $articlesRoot "topics\$Slug.md"
$keywordDirectory = Join-Path $articlesRoot "keywords\$Slug"

if (-not (Test-Path -LiteralPath $topicPath)) {
    throw "Approved topic package does not exist: $topicPath"
}

$topic = Get-Content -Raw -Encoding UTF8 -LiteralPath $topicPath
if ($topic -notmatch '(?im)^Outline status:\s*APPROVED\s*$') {
    throw "Topic package is not approved: $topicPath"
}

if (Test-Path -LiteralPath $keywordDirectory) {
    throw "Keyword project already exists: $keywordDirectory"
}

New-Item -ItemType Directory -Path $keywordDirectory | Out-Null
Copy-Item -LiteralPath $templatePath -Destination (Join-Path $keywordDirectory 'keyword-brief.md')

Write-Output "Created Findrix keyword project: $keywordDirectory"
