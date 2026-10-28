param()

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$required = @(
    'README.md', 'SETUP.md', 'AI_WORKFLOW.md', 'AGENTS.md', 'CLAUDE.md', 'GEMINI.md',
    '.env.example', '.gitignore', 'system/README.md',
    'scripts/handoff_smoke_test.ps1',
    'skills/findrix-system-setup/SKILL.md',
    '.agents/skills/findrix-system-setup/SKILL.md',
    '.claude/skills/findrix-system-setup/SKILL.md',
    'skills/findrix-article-01-research/SKILL.md',
    'skills/findrix-article-02-outline/SKILL.md',
    'skills/findrix-article-03-keywords/SKILL.md',
    'skills/findrix-article-04-draft/SKILL.md',
    'skills/findrix-article-05-review-release/SKILL.md',
    'skills/findrix-article-06-visuals-publish/SKILL.md',
    'skills/findrix-article-pipeline/SKILL.md',
    'skills/findrix-content-pipeline/SKILL.md',
    'skills/findrix-research-connectors/SKILL.md',
    'skills/findrix-visual-pipeline/SKILL.md'
)

$errors = @()
foreach ($relative in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $relative))) {
        $errors += "Missing required file: $relative"
    }
}

$forbidden = @('.env', '.tools', 'models', '.notebooklm', 'storage_state.json')
if (Test-Path -LiteralPath (Join-Path $root '.git')) {
    $safeRoot = $root.Replace('\', '/')
    $tracked = git -c safe.directory=$safeRoot -C $root ls-files
    foreach ($item in $forbidden) {
        if ($tracked | Where-Object { $_ -eq $item -or $_ -like "$item/*" -or $_ -like "*/$item" }) {
            $errors += "Forbidden tracked path: $item"
        }
    }

    $staleNames = $tracked | Where-Object {
        $_ -match '(?i)(^|/)(archive|[^/]*-task\.(md|txt)|[^/]*-result\.md)$'
    }
    foreach ($item in $staleNames) {
        $errors += "Stale operational artifact is tracked: $item"
    }

    $legacyPrefix = 'SMM' + '/articles/'
    $legacyPaths = git -c safe.directory=$safeRoot -C $root grep -l -I -F $legacyPrefix -- 2>$null
    foreach ($item in $legacyPaths) {
        $errors += "Legacy monorepo path remains: $item"
    }

    $machinePrefix = 'C:' + '\Users\'
    $absolutePaths = git -c safe.directory=$safeRoot -C $root grep -l -I -F $machinePrefix -- 2>$null
    foreach ($item in $absolutePaths) {
        $errors += "Machine-specific path remains: $item"
    }
}

$skillFiles = Get-ChildItem -LiteralPath (Join-Path $root 'skills') -Filter SKILL.md -Recurse -File
foreach ($skill in $skillFiles) {
    $text = Get-Content -LiteralPath $skill.FullName -Raw -Encoding UTF8
    if ($text -notmatch '(?s)^---\s*.*?name:\s*[a-z0-9-]+\s*.*?description:\s*.+?\s*---') {
        $errors += "Invalid skill frontmatter: $($skill.FullName)"
    }
}

$setupText = Get-Content -LiteralPath (Join-Path $root 'SETUP.md') -Raw -Encoding UTF8
foreach ($service in @('NotebookLM', 'Ahrefs MCP', 'Notion MCP', 'Figma MCP', 'GitHub')) {
    if ($setupText -notmatch [regex]::Escape($service)) {
        $errors += "Missing service setup section: $service"
    }
}

$codexConfig = Get-Content -LiteralPath (Join-Path $root '.codex/config.toml') -Raw -Encoding UTF8
foreach ($requiredConfig in @('[mcp_servers.ahrefs]', 'bearer_token_env_var = "AHREFS_MCP_TOKEN"', '[mcp_servers.notion]')) {
    if ($codexConfig -notmatch [regex]::Escape($requiredConfig)) {
        $errors += "Missing Codex MCP configuration: $requiredConfig"
    }
}

if ($setupText -notmatch 'trusted project') {
    $errors += 'SETUP.md must explain Codex project trust before MCP discovery.'
}

$pipelineText = Get-Content -LiteralPath (Join-Path $root 'skills/findrix-article-pipeline/SKILL.md') -Raw -Encoding UTF8
$orderedStages = @(
    'findrix-article-01-research',
    'findrix-article-02-outline',
    'Human Gate 1',
    'findrix-article-03-keywords',
    'findrix-article-04-draft',
    'findrix-article-05-review-release',
    'Human Gate 2',
    'findrix-article-06-visuals-publish'
)
$cursor = 0
foreach ($stage in $orderedStages) {
    $next = $pipelineText.IndexOf($stage, $cursor, [StringComparison]::Ordinal)
    if ($next -lt 0) {
        $errors += "Missing or out-of-order article stage: $stage"
        break
    }
    $cursor = $next + $stage.Length
}

if ($errors.Count) {
    $errors | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Host "Repository validation passed. Required files: $($required.Count); skills: $($skillFiles.Count)." -ForegroundColor Green
