param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z0-9]+(?:-[a-z0-9]+)*$')]
    [string]$Slug,

    [string]$ArticleTitle = "",

    [string]$DraftPath = ""
)

$articlesRoot = Resolve-Path (Join-Path $PSScriptRoot '..\..\..')
$projectRoot = Join-Path $articlesRoot "banners\$Slug"
$svgRoot = Join-Path $projectRoot 'svg'
$previewRoot = Join-Path $projectRoot 'preview'
$templatePath = Join-Path $articlesRoot 'system\templates\banner-brief-template.md'

New-Item -ItemType Directory -Path $svgRoot -Force | Out-Null
New-Item -ItemType Directory -Path $previewRoot -Force | Out-Null

$briefPath = Join-Path $projectRoot 'banner-brief.md'
if (-not (Test-Path -LiteralPath $briefPath)) {
    $brief = Get-Content -LiteralPath $templatePath -Raw
    $brief = $brief.Replace('{{SLUG}}', $Slug)
    $brief = $brief.Replace('{{ARTICLE_TITLE}}', $ArticleTitle)
    $brief = $brief.Replace('{{DRAFT_PATH}}', $DraftPath)
    Set-Content -LiteralPath $briefPath -Value $brief -Encoding utf8
}

$banners = @(
    @{ File = '01-core-distinction.svg'; Label = 'Core distinction' },
    @{ File = '02-decision-aid.svg'; Label = 'Decision aid' },
    @{ File = '03-example.svg'; Label = 'Example' }
)

foreach ($banner in $banners) {
    $svgPath = Join-Path $svgRoot $banner.File
    if (Test-Path -LiteralPath $svgPath) {
        continue
    }

    $svg = @"
<svg xmlns="http://www.w3.org/2000/svg" width="1600" height="900" viewBox="0 0 1600 900" role="img" aria-labelledby="title description">
  <title id="title">$($banner.Label)</title>
  <desc id="description">Findrix article banner editable source</desc>
  <g id="01_background">
    <rect id="background" width="1600" height="900" fill="#F7FAF8"/>
  </g>
  <g id="02_brand_grid"></g>
  <g id="03_primary_visual"></g>
  <g id="04_supporting_visual"></g>
  <g id="05_title">
    <text id="title_text" x="120" y="160" fill="#101412" font-family="Arial, sans-serif" font-size="64" font-weight="700">Replace with approved title</text>
  </g>
  <g id="06_explanation"></g>
  <g id="07_labels_and_data"></g>
  <g id="08_brand_mark">
    <text id="brand_text" x="120" y="800" fill="#101412" font-family="Arial, sans-serif" font-size="32" font-weight="700">Findrix</text>
    <path id="brand_tick" d="M232 790 L244 802 L266 770" fill="none" stroke="#00D96F" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
  </g>
</svg>
"@
    Set-Content -LiteralPath $svgPath -Value $svg -Encoding utf8
}

Write-Output "Banner project created: $projectRoot"
