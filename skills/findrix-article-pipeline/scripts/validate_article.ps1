param(
    [Parameter(Mandatory = $true)]
    [string]$DossierPath,

    [string]$ArticlePath,

    [ValidateSet('research', 'outline', 'keywords', 'draft', 'release')]
    [string]$Stage = 'research',

    [string]$KeywordBriefPath,
    [string]$KeywordWritingSetPath,
    [string]$TopicPackagePath,
    [string]$OutlineReviewPath,
    [string]$EditorialReviewPath,
    [string]$PublicationPackagePath
)

$ErrorActionPreference = 'Stop'
$articlesRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
$articlesRootPrefix = $articlesRoot.TrimEnd([System.IO.Path]::DirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
$errors = [System.Collections.Generic.List[string]]::new()

function Resolve-ArticlePath {
    param(
        [string]$Path,
        [bool]$MustExist = $true
    )

    if ([string]::IsNullOrWhiteSpace($Path)) {
        return $null
    }

    $candidatePath = if ([System.IO.Path]::IsPathRooted($Path)) {
        $Path
    } else {
        Join-Path (Get-Location) $Path
    }
    $fullPath = [System.IO.Path]::GetFullPath($candidatePath)
    $isArticlesRoot = $fullPath.Equals($articlesRoot, [System.StringComparison]::OrdinalIgnoreCase)
    if (-not $isArticlesRoot -and -not $fullPath.StartsWith($articlesRootPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Path must stay under SMM/articles: $fullPath"
    }
    if ($MustExist -and -not (Test-Path -LiteralPath $fullPath)) {
        throw "Required file does not exist: $fullPath"
    }
    return $fullPath
}

function Require-Text {
    param(
        [string]$Content,
        [string[]]$Needles,
        [string]$Label
    )

    foreach ($needle in $Needles) {
        if (-not $Content.Contains($needle)) {
            $errors.Add("$Label missing $needle")
        }
    }
}

function Has-ReviewerValue {
    param(
        [string]$Content,
        [string]$Field
    )

    return $Content -match "(?im)^\|\s*$([regex]::Escape($Field))\s*\|\s*(?!\s*\|)[^|]+\|"
}

$resolvedDossier = Resolve-ArticlePath $DossierPath
$researchDirectory = Split-Path -Parent $resolvedDossier
$articleSlug = Split-Path -Leaf $researchDirectory

if (-not $KeywordBriefPath) {
    $KeywordBriefPath = Join-Path $articlesRoot "keywords\$articleSlug\keyword-brief.md"
}
if (-not $KeywordWritingSetPath) {
    $KeywordWritingSetPath = Join-Path $articlesRoot "keywords\$articleSlug\keywords-writing-set.csv"
}
if (-not $TopicPackagePath) {
    $TopicPackagePath = Join-Path $articlesRoot "topics\$articleSlug.md"
}
if (-not $OutlineReviewPath) {
    $OutlineReviewPath = Join-Path $researchDirectory 'outline-review.md'
}
if (-not $EditorialReviewPath) {
    $EditorialReviewPath = Join-Path $researchDirectory 'editorial-review.md'
}
if (-not $PublicationPackagePath) {
    $PublicationPackagePath = Join-Path $researchDirectory 'publication-package.md'
}

$dossier = Get-Content -Raw -Encoding UTF8 -LiteralPath $resolvedDossier

Require-Text $dossier @(
    '## Decision',
    '## Research questions',
    '## Source manifest',
    '## Evidence ledger',
    '## Contradictions',
    '## Gate'
) 'Dossier'

$approvedClaims = [regex]::Matches($dossier, '(?m)^\|\s*C-\d+\s*\|.*\|\s*approved\s*\|')
if ($approvedClaims.Count -eq 0) {
    $errors.Add('Dossier has no approved evidence claims')
}

if ($dossier -match '\|\s*C-\d+\s*\|.*\|\s*(hypothesis|captured|disputed|expired)\s*\|') {
    $errors.Add('Dossier contains claims that are not approved for the current stage')
}

if ($Stage -in @('outline', 'keywords', 'draft', 'release')) {
    Require-Text $dossier @(
        '## Editorial question',
        '## Research design',
        '## Real-material inventory',
        '## Research memo',
        '## Non-obvious findings',
        '## Editorial thesis'
    ) 'Dossier'

    if ($dossier -notmatch '(?m)^\|\s*A-\d+\s*\|') {
        $errors.Add('Dossier has no real-material artifact with an A-### ID')
    }

    $findingCount = [regex]::Matches($dossier, '(?m)^\|\s*F-\d+\s*\|').Count
    if ($findingCount -lt 3) {
        $errors.Add('Dossier must contain at least three non-obvious findings with F-### IDs')
    }

    $resolvedOutlineReview = Resolve-ArticlePath $OutlineReviewPath
    $outlineReview = Get-Content -Raw -Encoding UTF8 -LiteralPath $resolvedOutlineReview
    Require-Text $outlineReview @(
        '## Non-obvious findings',
        '## Editorial thesis',
        '## Opening contract',
        '## Diagnostic action map',
        '## Running-example progression',
        '## Framework continuity',
        '## Reader journey',
        '## Section cards',
        '## Example plan',
        '## Exclusions'
    ) 'Outline review'
}

if ($Stage -in @('keywords', 'draft', 'release')) {
    if ($outlineReview -notmatch '(?im)^Outline status:\s*APPROVED\s*$') {
        $errors.Add('Keyword research and drafting are blocked until Outline status is APPROVED')
    }
    if (-not (Has-ReviewerValue $outlineReview 'Human reviewer')) {
        $errors.Add('Outline review has no human reviewer')
    }
    if (-not (Has-ReviewerValue $outlineReview 'Approval date')) {
        $errors.Add('Outline review has no approval date')
    }

    $resolvedTopicPackage = Resolve-ArticlePath $TopicPackagePath
    $topicPackage = Get-Content -Raw -Encoding UTF8 -LiteralPath $resolvedTopicPackage
    Require-Text $topicPackage @(
        '## Non-obvious findings',
        '## Editorial thesis',
        '## Opening contract',
        '## Diagnostic action map',
        '## Running-example progression',
        '## Framework continuity',
        '## Reader journey',
        '## Section cards',
        'Outline status: APPROVED'
    ) 'Approved topic package'

    $resolvedKeywordBrief = Resolve-ArticlePath $KeywordBriefPath
    $keywordBrief = Get-Content -Raw -Encoding UTF8 -LiteralPath $resolvedKeywordBrief
    Require-Text $keywordBrief @(
        '## Primary keyword',
        '## Secondary clusters',
        '## Question keywords',
        '## Semantic deduplication',
        '## Active writing set',
        '## Editorial effect',
        'Keyword status: READY FOR DRAFT'
    ) 'Keyword brief'

    $resolvedKeywordWritingSet = Resolve-ArticlePath $KeywordWritingSetPath
    $keywordWritingSet = @(Import-Csv -LiteralPath $resolvedKeywordWritingSet)
    if ($keywordWritingSet.Count -eq 0) {
        $errors.Add('Keyword writing set is empty')
    } else {
        $requiredColumns = @('keyword', 'role', 'semantic_cluster', 'mapped_section', 'usage_rule')
        $actualColumns = @($keywordWritingSet[0].PSObject.Properties.Name)
        foreach ($column in $requiredColumns) {
            if ($column -notin $actualColumns) {
                $errors.Add("Keyword writing set missing column: $column")
            }
        }

        if ($keywordWritingSet.Count -gt 15) {
            $errors.Add("Keyword writing set has $($keywordWritingSet.Count) rows; maximum is 15")
        }

        $primaryCount = @($keywordWritingSet | Where-Object { $_.role -eq 'primary' }).Count
        if ($primaryCount -ne 1) {
            $errors.Add("Keyword writing set must contain exactly one primary keyword; found $primaryCount")
        }

        $duplicateKeywords = @(
            $keywordWritingSet |
                Group-Object { $_.keyword.Trim().ToLowerInvariant() } |
                Where-Object { $_.Count -gt 1 }
        )
        if ($duplicateKeywords.Count -gt 0) {
            $errors.Add('Keyword writing set contains duplicate keyword rows')
        }

        foreach ($row in $keywordWritingSet) {
            if ([string]::IsNullOrWhiteSpace($row.keyword) -or
                [string]::IsNullOrWhiteSpace($row.semantic_cluster) -or
                [string]::IsNullOrWhiteSpace($row.mapped_section) -or
                [string]::IsNullOrWhiteSpace($row.usage_rule)) {
                $errors.Add('Every active keyword needs a semantic cluster, approved section and usage rule')
                break
            }
        }
    }
}

if ($Stage -in @('draft', 'release')) {
    if ([string]::IsNullOrWhiteSpace($ArticlePath)) {
        $errors.Add('ArticlePath is required for draft and release stages')
    } else {
        $resolvedArticle = Resolve-ArticlePath $ArticlePath
        $article = Get-Content -Raw -Encoding UTF8 -LiteralPath $resolvedArticle

        Require-Text $article @('**TL;DR**', '# Sources', '# [Facts appendix:', '# [Check before publishing]') 'Article'

        $publicBody = ([regex]::Split($article, '(?m)^# Sources\s*$')[0]).TrimEnd()
        $publicCharacterCount = $publicBody.Length
        $practicalExampleCount = [regex]::Matches($publicBody, '(?im)^\s*\*\*(?:Worked example|Practical example)\s+\d+:').Count
        $lengthExceptionApproved = $topicPackage -match '(?im)^\|\s*Length exception\s*\|\s*APPROVED\s*\|'

        if ($publicCharacterCount -gt 12000 -and -not $lengthExceptionApproved) {
            $errors.Add("Article public body has $publicCharacterCount characters; maximum is 12000 without an approved length exception")
        } elseif ($publicCharacterCount -lt 9000 -or $publicCharacterCount -gt 11000) {
            Write-Warning "Article public body has $publicCharacterCount characters; default target range is 9000-11000"
        }

        if ($practicalExampleCount -lt 1) {
            $errors.Add('Article needs at least one labelled practical example')
        } elseif ($practicalExampleCount -gt 3) {
            $errors.Add("Article has $practicalExampleCount practical examples; maximum is 3")
        }

        if ($article.Contains('—')) {
            $errors.Add('Article contains an em dash')
        }

        $publicArticle = ([regex]::Split($article, '(?m)^# \[Facts appendix:')[0])
        $competitorBlocklistPath = Join-Path $articlesRoot 'system\competitor-link-blocklist.txt'
        if (Test-Path -LiteralPath $competitorBlocklistPath) {
            foreach ($domain in Get-Content -Encoding UTF8 -LiteralPath $competitorBlocklistPath) {
                $domain = $domain.Trim()
                if ([string]::IsNullOrWhiteSpace($domain) -or $domain.StartsWith('#')) {
                    continue
                }
                if ($publicArticle -match "(?i)https?://(?:www\.)?$([regex]::Escape($domain))(?:/|\)|\s|$)") {
                    $errors.Add("Public article links to blocked competitor domain: $domain")
                }
            }
        }

        if ($article -match '(?i)\bTODO\b|\[verify\]|\[citation needed\]') {
            $errors.Add('Article contains unresolved verification placeholders')
        }
    }
}

if ($Stage -eq 'release') {
    $resolvedEditorialReview = Resolve-ArticlePath $EditorialReviewPath
    $editorialReview = Get-Content -Raw -Encoding UTF8 -LiteralPath $resolvedEditorialReview

    Require-Text $editorialReview @(
        '## Thesis and logic',
        '## Depth and human material',
        '## Prose',
        '## Findrix',
        '## Keywords and evidence',
        '## Publication package',
        '## Editorial decision log',
        '## Pre-publication verification'
    ) 'Editorial review'

    $resolvedPublicationPackage = Resolve-ArticlePath $PublicationPackagePath
    $publicationPackage = Get-Content -Raw -Encoding UTF8 -LiteralPath $resolvedPublicationPackage
    Require-Text $publicationPackage @(
        '## Page metadata',
        '## Meta description',
        '## Answer block',
        '## Key takeaways',
        '## Structured data',
        '## FAQ candidates',
        '## Read next',
        '## Pre-publication verification'
    ) 'Publication package'

    if ($publicationPackage -notmatch '(?im)^Package status:\s*APPROVED\s*$') {
        $errors.Add('Release is blocked until Package status is APPROVED')
    }

    if ($editorialReview -notmatch '(?im)^Editorial status:\s*APPROVED\s*$') {
        $errors.Add('Release is blocked until Editorial status is APPROVED')
    }
    if (-not (Has-ReviewerValue $editorialReview 'Human reviewer')) {
        $errors.Add('Editorial review has no human reviewer')
    }
    if (-not (Has-ReviewerValue $editorialReview 'Review date')) {
        $errors.Add('Editorial review has no review date')
    }
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Output "PASS: $Stage stage satisfies the Findrix article pipeline gate."
