param(
    [Parameter(Position=0, ValueFromRemainingArguments=$true)]
    [string[]]$UrlParts,

    [switch]$DryRun
)

# Combine all arguments (handles cases where & splits the URL)
$Url = $UrlParts -join ' '
$Url = $Url.Trim()

# Validate and sanitize URL - only allow safe protocols
if ($Url -match '^(https?|file)://') {
    # URL already has a safe protocol
} elseif ($Url -match '^(javascript|data|vbscript|about):') {
    Write-Host "Error: Unsafe protocol detected. Only http://, https://, and file:/// are allowed." -ForegroundColor Red
    exit 1
} else {
    # Add https:// if no protocol specified
    $Url = "https://$Url"
}

# Check for Edge installation
$edgePaths = @(
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
    "${env:ProgramFiles}\Microsoft\Edge\Application\msedge.exe"
)

$edgeFound = $false
foreach ($edgePath in $edgePaths) {
    if (Test-Path $edgePath) {
        $edgeFound = $true
        if ($DryRun) {
            Write-Host "[DRY RUN] Would execute: $edgePath --app=$Url" -ForegroundColor Cyan
        } else {
            # Use Start-Process for better security and argument handling
            Start-Process -FilePath $edgePath -ArgumentList "--app=$Url"
        }
        break
    }
}

if (-not $edgeFound) {
    Write-Host "Error: Microsoft Edge not found in standard installation paths." -ForegroundColor Red
    Write-Host "Please ensure Edge is installed or edit borderless-edge.ps1 with your Edge path." -ForegroundColor Red
    exit 1
}
