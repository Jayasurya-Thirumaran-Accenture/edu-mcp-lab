<#
    verify_setup.ps1
    Checks that every tool this lab needs is installed and on your PATH.
    It changes nothing on your machine — it only reads version numbers and
    prints PASS or FAIL for each one.

    Run it from the repo root in PowerShell:
        powershell -ExecutionPolicy Bypass -File .\scripts\verify_setup.ps1

    macOS / Linux note: there is no .ps1 equivalent shipped here, but you can
    check the same tools by hand:
        python3 --version ; uv --version ; node --version ; npx --version ; claude --version
#>

$ErrorActionPreference = 'Continue'

Write-Host ""
Write-Host "  MCP Content Lab - setup check" -ForegroundColor Cyan
Write-Host "  --------------------------------"

$allPass = $true

function Test-Tool {
    param(
        [string]$Name,       # friendly name shown to the learner
        [string]$Command,    # executable to call
        [string[]]$VersionArgs = @('--version'),
        [string]$Hint        # what to do if it is missing
    )

    $exe = Get-Command $Command -ErrorAction SilentlyContinue
    if (-not $exe) {
        Write-Host ("  [FAIL] {0,-22} not found" -f $Name) -ForegroundColor Red
        if ($Hint) { Write-Host ("         -> {0}" -f $Hint) -ForegroundColor DarkYellow }
        $script:allPass = $false
        return
    }

    try {
        $raw = (& $Command $VersionArgs 2>&1 | Select-Object -First 1)
    } catch {
        $raw = $null
    }

    if ([string]::IsNullOrWhiteSpace($raw)) {
        Write-Host ("  [WARN] {0,-22} found, but no version reported" -f $Name) -ForegroundColor Yellow
        return
    }

    Write-Host ("  [PASS] {0,-22} {1}" -f $Name, ($raw.ToString().Trim())) -ForegroundColor Green
}

Test-Tool -Name "Python 3.10+"    -Command "python" -Hint "Install from python.org, then reopen PowerShell."
Test-Tool -Name "uv / uvx"        -Command "uv"     -Hint "Install uv: https://docs.astral.sh/uv/  (powershell: irm https://astral.sh/uv/install.ps1 | iex)"
Test-Tool -Name "uvx (runner)"    -Command "uvx"    -Hint "Comes with uv. If 'uv' passed but this failed, reopen PowerShell so PATH refreshes."
Test-Tool -Name "Node.js 20+"     -Command "node"   -Hint "Install the LTS build from nodejs.org, then reopen PowerShell."
Test-Tool -Name "npx (Node)"      -Command "npx"    -Hint "Comes with Node.js. Reopen PowerShell if 'node' passed but this failed."
Test-Tool -Name "Claude Code CLI" -Command "claude" -Hint "Install Claude Code and run 'claude' once to sign in."
Test-Tool -Name "Git"             -Command "git"    -Hint "Install from git-scm.com, then reopen PowerShell."

Write-Host "  --------------------------------"
if ($allPass) {
    Write-Host "  All required tools are present. You are ready for Step 2." -ForegroundColor Green
    exit 0
} else {
    Write-Host "  Some tools are missing. Fix the FAIL lines above, reopen" -ForegroundColor Red
    Write-Host "  PowerShell, then run this script again." -ForegroundColor Red
    exit 1
}
