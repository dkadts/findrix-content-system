param(
    [Parameter(Mandatory = $true)]
    [string[]]$SeedKeywords,

    [Parameter(Mandatory = $true)]
    [string]$OutputDirectory,

    [string]$Country = 'us',

    [ValidateRange(1, 500)]
    [int]$Limit = 100,

    [string]$ApiKey
)

$ErrorActionPreference = 'Stop'
$articlesRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
$articlesRootPrefix = $articlesRoot.TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
$envPath = Join-Path $articlesRoot '.env'

if (Test-Path -LiteralPath $envPath) {
    foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $envPath) {
        if ($line -match '^\s*#' -or [string]::IsNullOrWhiteSpace($line)) {
            continue
        }
        if ($line -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)\s*$') {
            $name = $Matches[1]
            $value = $Matches[2].Trim().Trim('"').Trim("'")
            if ([string]::IsNullOrWhiteSpace([Environment]::GetEnvironmentVariable($name))) {
                [Environment]::SetEnvironmentVariable($name, $value, 'Process')
            }
        }
    }
}

if ([string]::IsNullOrWhiteSpace($ApiKey)) {
    $ApiKey = $env:AHREFS_API_KEY
}
$outputCandidate = if ([System.IO.Path]::IsPathRooted($OutputDirectory)) {
    $OutputDirectory
} else {
    Join-Path (Get-Location) $OutputDirectory
}
$outputFullPath = [System.IO.Path]::GetFullPath($outputCandidate)
$isArticlesRoot = $outputFullPath.Equals($articlesRoot, [System.StringComparison]::OrdinalIgnoreCase)

if (-not $isArticlesRoot -and -not $outputFullPath.StartsWith($articlesRootPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "OutputDirectory must stay under SMM/articles: $outputFullPath"
}

if ([string]::IsNullOrWhiteSpace($ApiKey)) {
    throw 'Missing Ahrefs API key. Set AHREFS_API_KEY or pass -ApiKey.'
}

if ($SeedKeywords.Count -gt 8) {
    throw 'Use no more than 8 seed keywords per collection run.'
}

New-Item -ItemType Directory -Force -Path $outputFullPath | Out-Null

function Encode-QueryValue {
    param([string]$Value)
    return [uri]::EscapeDataString($Value)
}

function Invoke-AhrefsMatchingTerms {
    param([string]$Terms)

    $select = 'keyword,parent_topic,volume,global_volume,difficulty,traffic_potential,intents,serp_features,cpc'
    $keywords = $SeedKeywords -join ','
    $query = @(
        "select=$(Encode-QueryValue $select)"
        "keywords=$(Encode-QueryValue $keywords)"
        "country=$(Encode-QueryValue $Country.ToLowerInvariant())"
        "terms=$(Encode-QueryValue $Terms)"
        'match_mode=terms'
        "limit=$Limit"
        'output=json'
    ) -join '&'

    $uri = "https://api.ahrefs.com/v3/keywords-explorer/matching-terms?$query"
    $headers = @{
        Authorization = "Bearer $ApiKey"
        Accept = 'application/json'
    }

    return Invoke-RestMethod -Method Get -Uri $uri -Headers $headers
}

$allTerms = Invoke-AhrefsMatchingTerms -Terms 'all'
$questions = Invoke-AhrefsMatchingTerms -Terms 'questions'

$rows = [System.Collections.Generic.List[object]]::new()
foreach ($report in @(
    @{ Name = 'matching_terms'; Data = $allTerms.keywords },
    @{ Name = 'questions'; Data = $questions.keywords }
)) {
    foreach ($item in $report.Data) {
        $rows.Add([pscustomobject]@{
            keyword = $item.keyword
            report = $report.Name
            parent_topic = $item.parent_topic
            volume = $item.volume
            global_volume = $item.global_volume
            difficulty = $item.difficulty
            traffic_potential = $item.traffic_potential
            cpc_usd = if ($null -eq $item.cpc) { $null } else { [math]::Round($item.cpc / 100, 2) }
            intents = if ($null -eq $item.intents) { '' } else { $item.intents | ConvertTo-Json -Compress }
            serp_features = if ($null -eq $item.serp_features) { '' } else { $item.serp_features -join ',' }
        })
    }
}

$metadata = [ordered]@{
    collected_at_utc = [DateTime]::UtcNow.ToString('o')
    source = 'Ahrefs API v3 Keywords Explorer matching-terms'
    country = $Country.ToLowerInvariant()
    seed_keywords = $SeedKeywords
    limit_per_report = $Limit
    reports = @('matching_terms', 'questions')
}

$rawPath = Join-Path $outputFullPath 'keywords-ahrefs.json'
$csvPath = Join-Path $outputFullPath 'keywords-ahrefs.csv'

[ordered]@{
    metadata = $metadata
    matching_terms = $allTerms.keywords
    questions = $questions.keywords
} | ConvertTo-Json -Depth 12 | Set-Content -Encoding UTF8 -LiteralPath $rawPath

$rows |
    Sort-Object @{ Expression = { if ($null -eq $_.volume) { -1 } else { $_.volume } }; Descending = $true }, keyword |
    Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath $csvPath

Write-Output "Saved raw Ahrefs response: $rawPath"
Write-Output "Saved normalized keyword data: $csvPath"
