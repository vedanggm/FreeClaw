param (
    [switch]$Fast
)

$ErrorActionPreference = "Stop"

# Identify script location
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# Override base URL to point to ultra-fast local LiteLLM relay
$env:ANTHROPIC_BASE_URL="http://localhost:4000"
$env:ANTHROPIC_API_KEY="sk-ant-dummy-key"

# Scrub polluted tokens to avoid HTTP Auth-Negotiation overheads
if (Test-Path Env:\ANTHROPIC_AUTH_TOKEN) {
    Remove-Item Env:\ANTHROPIC_AUTH_TOKEN
}

# Collect whatever additional commands the user passes in
$PassThruArgs = $args

if ($Fast) {
    Write-Host "============================" -ForegroundColor Magenta
    Write-Host "[⚡ FAST MODE ENABLED]" -ForegroundColor Magenta
    Write-Host "Routing payload to Llama 3.1 8B Instruct." -ForegroundColor Gray
    Write-Host "Expect <800ms Time-To-First-Token." -ForegroundColor Gray
    Write-Host "============================" -ForegroundColor Magenta
    
    # Force Claude CLI to use its Haiku identifier (which our proxy intercepts into 8B)
    # We use Invoke-Expression or direct invocation array
    $LaunchArgs = @("--model", "claude-3-haiku-20240307") + $PassThruArgs
    & claude $LaunchArgs
} else {
    Write-Host "============================" -ForegroundColor Green
    Write-Host "[🏆 QUALITY MODE ENABLED]" -ForegroundColor Green
    Write-Host "Routing payload to Llama 3.3 70B Instruct." -ForegroundColor Gray
    Write-Host "Expect deep reasoning logic execution." -ForegroundColor Gray
    Write-Host "============================" -ForegroundColor Green
    
    & claude $PassThruArgs
}
