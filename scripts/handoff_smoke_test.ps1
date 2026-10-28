param()

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$safeRoot = $root.Replace('\', '/')
$target = Join-Path $root ('.tmp-handoff-' + [guid]::NewGuid().ToString('N'))

try {
    git -c safe.directory=$safeRoot clone --quiet $root $target
    if ($LASTEXITCODE -ne 0) { throw 'Could not create a clean local clone.' }

    foreach ($forbidden in @('.env', '.tools', 'models', '.tmp-yosif-xlsx')) {
        if (Test-Path -LiteralPath (Join-Path $target $forbidden)) {
            throw "Local-only path leaked into clone: $forbidden"
        }
    }

    powershell -ExecutionPolicy Bypass -File (Join-Path $target 'scripts/validate_repository.ps1')
    if ($LASTEXITCODE -ne 0) { throw 'Clean-clone repository validation failed.' }

    $pipelineScripts = Join-Path $target 'skills/findrix-article-pipeline/scripts'
    powershell -ExecutionPolicy Bypass -File (Join-Path $pipelineScripts 'new_article_project.ps1') -Slug handoff-smoke-test
    if ($LASTEXITCODE -ne 0) { throw 'Research scaffold failed.' }

    $previousErrorAction = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    powershell -ExecutionPolicy Bypass -File (Join-Path $pipelineScripts 'new_keyword_project.ps1') -Slug handoff-smoke-test *> $null
    $gateExitCode = $LASTEXITCODE
    $ErrorActionPreference = $previousErrorAction
    if ($gateExitCode -eq 0) { throw 'Keyword stage bypassed Human Gate 1.' }

    @(
        '# Handoff smoke test',
        '',
        'Outline status: APPROVED',
        '',
        'Reviewer: automated smoke test',
        'Date: 2026-10-28'
    ) | Set-Content -LiteralPath (Join-Path $target 'topics/handoff-smoke-test.md') -Encoding UTF8

    powershell -ExecutionPolicy Bypass -File (Join-Path $pipelineScripts 'new_keyword_project.ps1') -Slug handoff-smoke-test
    if ($LASTEXITCODE -ne 0) { throw 'Keyword scaffold failed after Human Gate 1.' }

    Set-Content -LiteralPath (Join-Path $target 'drafts/handoff-smoke-test.md') -Value '# Draft' -Encoding UTF8
    powershell -ExecutionPolicy Bypass -File (Join-Path $pipelineScripts 'new_banner_project.ps1') `
        -Slug handoff-smoke-test `
        -ArticleTitle 'Handoff smoke test' `
        -DraftPath 'drafts/handoff-smoke-test.md'
    if ($LASTEXITCODE -ne 0) { throw 'Banner scaffold failed.' }

    $svgCount = (Get-ChildItem -LiteralPath (Join-Path $target 'banners/handoff-smoke-test/svg') -Filter *.svg -File).Count
    if ($svgCount -ne 3) { throw "Expected three SVG files, found $svgCount." }

    Write-Host 'Handoff smoke test passed: clean clone, research scaffold, Human Gate 1, keyword scaffold and three-banner scaffold.' -ForegroundColor Green
}
finally {
    if (Test-Path -LiteralPath $target) {
        $resolvedTarget = (Resolve-Path $target).Path
        if (-not $resolvedTarget.StartsWith($root, [StringComparison]::OrdinalIgnoreCase) -or
            -not ([IO.Path]::GetFileName($resolvedTarget)).StartsWith('.tmp-handoff-', [StringComparison]::Ordinal)) {
            throw "Refusing to remove unexpected smoke-test path: $resolvedTarget"
        }
        Remove-Item -LiteralPath $resolvedTarget -Recurse -Force
    }
}
