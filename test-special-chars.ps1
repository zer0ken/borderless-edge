# PowerShell Special Character Tests

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Special Character Tests (PowerShell)" -ForegroundColor Cyan
Write-Host "================================`n" -ForegroundColor Cyan

$tests = @(
    @{name="Ampersand (&)"; url='https://youtu.be/test?list=123&t=456'},
    @{name="Pipe (|)"; url='https://example.com?filter=test|value'},
    @{name="Semicolon (;)"; url='https://example.com?a=1;b=2'},
    @{name="Dollar ($)"; url='https://example.com?price=$100'},
    @{name="Percent (%)"; url='https://example.com?discount=50%'},
    @{name="Parentheses ()"; url='https://example.com?func=(test)'},
    @{name="Greater/Less (<>)"; url='https://example.com?range=1<>100'},
    @{name="Backtick (`)"; url='https://example.com?code=`test'},
    @{name="Caret (^)"; url='https://example.com?exp=2^3'},
    @{name="Multiple special"; url='https://youtu.be/video?list=PL123&t=456&feature=share'}
)

foreach ($test in $tests) {
    Write-Host "Test: $($test.name)" -ForegroundColor Yellow
    Write-Host "URL: $($test.url)" -ForegroundColor Gray

    try {
        # Call the actual script with the test URL in dry-run mode
        $result = & "$PSScriptRoot\borderless-edge.ps1" -DryRun $test.url 2>&1 | Out-String

        if ($result -like "*DRY RUN*" -and $result -notlike "*Error*") {
            Write-Host "[PASS] $($result.Trim())" -ForegroundColor Green
        } elseif ($result -like "*Error*") {
            Write-Host "[FAIL] $($result.Trim())" -ForegroundColor Red
        } else {
            Write-Host "[UNKNOWN] $($result.Trim())" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "[ERROR] $($_.Exception.Message)" -ForegroundColor Red
    }
    Write-Host ""
}

Write-Host "================================" -ForegroundColor Cyan
Write-Host "All tests completed!" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
