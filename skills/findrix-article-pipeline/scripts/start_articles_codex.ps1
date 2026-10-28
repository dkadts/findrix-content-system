param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$CodexArguments
)

$ErrorActionPreference = 'Stop'
$articlesRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
$envPath = Join-Path $articlesRoot '.env'

if (-not (Test-Path -LiteralPath $envPath)) {
    throw "Missing environment file: $envPath"
}

foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $envPath) {
    if ($line -match '^\s*#' -or [string]::IsNullOrWhiteSpace($line)) {
        continue
    }
    if ($line -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)\s*$') {
        $name = $Matches[1]
        $value = $Matches[2].Trim().Trim('"').Trim("'")
        if (-not [string]::IsNullOrWhiteSpace($value)) {
            [Environment]::SetEnvironmentVariable($name, $value, 'Process')
        }
    }
}

if ([string]::IsNullOrWhiteSpace($env:AHREFS_MCP_TOKEN)) {
    throw 'Missing AHREFS_MCP_TOKEN in SMM/articles/.env.'
}

$codexExecutable = Get-ChildItem -LiteralPath (Join-Path $env:LOCALAPPDATA 'OpenAI\Codex\bin') -Directory -ErrorAction SilentlyContinue |
    Sort-Object LastWriteTime -Descending |
    ForEach-Object { Join-Path $_.FullName 'codex.exe' } |
    Where-Object { Test-Path -LiteralPath $_ } |
    Select-Object -First 1

if (-not $codexExecutable) {
    $codexCommand = Get-Command codex -ErrorAction SilentlyContinue
    $codexExecutable = if ($codexCommand) { $codexCommand.Source } else { $null }
}

if (-not $codexExecutable) {
    $extensionRoots = @(
        (Join-Path $env:USERPROFILE '.cursor\extensions'),
        (Join-Path $env:USERPROFILE '.vscode\extensions')
    )
    $codexExecutable = $extensionRoots |
        Where-Object { Test-Path -LiteralPath $_ } |
        ForEach-Object { Get-ChildItem -LiteralPath $_ -Directory -Filter 'openai.chatgpt-*' -ErrorAction SilentlyContinue } |
        Sort-Object LastWriteTime -Descending |
        ForEach-Object { Join-Path $_.FullName 'bin\windows-x86_64\codex.exe' } |
        Where-Object { Test-Path -LiteralPath $_ } |
        Select-Object -First 1
}

if (-not $codexExecutable) {
    throw 'Codex executable was not found in PATH, Cursor extensions or VS Code extensions.'
}

$configOverrides = @(
    '-c', 'mcp_servers.ahrefs.url="https://api.ahrefs.com/mcp/mcp"',
    '-c', 'mcp_servers.ahrefs.bearer_token_env_var="AHREFS_MCP_TOKEN"',
    '-c', 'mcp_servers.notion.url="https://mcp.notion.com/mcp"'
)

& $codexExecutable -C $articlesRoot @configOverrides @CodexArguments
exit $LASTEXITCODE
