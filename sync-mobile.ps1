# Sync the PWA's index.html to the standalone iPhone version
# Run from the loma-field-app folder, or from anywhere:
#   powershell -File "C:\Users\lewis\OneDrive\Desktop\Claude\loma-field-app\sync-mobile.ps1"

$src  = Join-Path $PSScriptRoot "index.html"
$dest = Join-Path (Split-Path $PSScriptRoot) "loma-app-iphone.html"

if (-not (Test-Path $src)) {
    Write-Host "Source not found: $src" -ForegroundColor Red
    exit 1
}

Copy-Item $src $dest -Force
Write-Host "Synced: $dest" -ForegroundColor Green
Write-Host "  from: $src"
