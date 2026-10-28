param()

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$required = @(
    'README.md', 'SETUP.md', 'AI_WORKFLOW.md', 'AGENTS.md', 'CLAUDE.md', 'GEMINI.md',
    '.env.example', '.gitignore', 'system/README.md',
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
}

$skillFiles = Get-ChildItem -LiteralPath (Join-Path $root 'skills') -Filter SKILL.md -Recurse -File
foreach ($skill in $skillFiles) {
    $text = Get-Content -LiteralPath $skill.FullName -Raw -Encoding UTF8
    if ($text -notmatch '(?s)^---\s*.*?name:\s*[a-z0-9-]+\s*.*?description:\s*.+?\s*---') {
        $errors += "Invalid skill frontmatter: $($skill.FullName)"
    }
}

if ($errors.Count) {
    $errors | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Host "Repository validation passed. Required files: $($required.Count); skills: $($skillFiles.Count)." -ForegroundColor Green
