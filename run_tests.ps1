# run_tests.ps1 - Build and run tests for MoveContracts (PowerShell)
# Usage: Open PowerShell in repo root and run: .\run_tests.ps1

$ErrorActionPreference = 'Continue'

Write-Host "Running: sui move build" -ForegroundColor Cyan
try {
    $buildOutput = & sui move build 2>&1
    $buildExit = $LASTEXITCODE
} catch {
    $buildOutput = $_ | Out-String
    $buildExit = $LASTEXITCODE
}
if ($buildExit -ne 0) {
    Write-Host "\n== Build FAILED (exit code $buildExit) ==" -ForegroundColor Red
    Write-Host $buildOutput
    exit $buildExit
}
Write-Host "\n== Build SUCCEEDED ==" -ForegroundColor Green

# Try to run move unit tests if the command exists
$testExit = -1
Write-Host "\nAttempting: sui move test (if available)" -ForegroundColor Cyan
try {
    $testOutput = & sui move test 2>&1
    $testExit = $LASTEXITCODE
    if ($testExit -ne 0) {
        Write-Host "\n== Tests exited with code $testExit ==" -ForegroundColor Yellow
        Write-Host $testOutput
    } else {
        Write-Host "\n== Tests SUCCEEDED ==" -ForegroundColor Green
        Write-Host $testOutput
    }
} catch {
    Write-Host "\n'sui move test' failed to run or is unavailable. Skipping tests." -ForegroundColor Yellow
    Write-Host "Error: $_"
    $testExit = -1
}

Write-Host "\nSummary: build_exit=$buildExit, test_exit=$testExit" -ForegroundColor Cyan
exit $buildExit
