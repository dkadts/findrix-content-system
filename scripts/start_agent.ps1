param(
    [ValidateSet('codex', 'claude', 'gemini')]
    [string]$Agent = 'codex',
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$AgentArguments
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$envPath = Join-Path $root '.env'

if (Test-Path -LiteralPath $envPath) {
    foreach ($line in Get-Content -LiteralPath $envPath -Encoding UTF8) {
        if ($line -match '^\s*#' -or [string]::IsNullOrWhiteSpace($line)) { continue }
        if ($line -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)\s*$') {
            $name = $Matches[1]
            $value = $Matches[2].Trim().Trim('"').Trim("'")
            if ($value) { [Environment]::SetEnvironmentVariable($name, $value, 'Process') }
        }
    }
}

$command = Get-Command $Agent -ErrorAction SilentlyContinue
if (-not $command) { throw "$Agent is not installed or is not available in PATH." }

Push-Location $root
try {
    if ($Agent -eq 'codex') {
        & $command.Source -C $root @AgentArguments
    } else {
        & $command.Source @AgentArguments
    }
    exit $LASTEXITCODE
} finally {
    Pop-Location
}
