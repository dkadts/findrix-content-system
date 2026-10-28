param()

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$envFile = Join-Path $root '.env'
$envExample = Join-Path $root '.env.example'

if (-not (Test-Path -LiteralPath $envFile)) {
    Copy-Item -LiteralPath $envExample -Destination $envFile
    Write-Host 'Created .env from .env.example. Add credentials locally.' -ForegroundColor Yellow
}

$commands = @('git', 'python', 'gh', 'codex', 'claude', 'gemini', 'notebooklm')
foreach ($name in $commands) {
    $command = Get-Command $name -ErrorAction SilentlyContinue
    $status = if ($command) { $command.Source } else { 'not installed or not in PATH' }
    Write-Host ("{0,-12} {1}" -f $name, $status)
}

Write-Host ''
Write-Host 'Next: fill .env, authenticate required services, then run scripts/validate_repository.ps1.'
