# Kimi 2.6 Code - Windows Installation Script
# This script installs Bun (if not present), installs dependencies, and builds the project.

Write-Host "Starting Kimi 2.6 Code Installation for Windows..." -ForegroundColor Cyan

# 1. Check if Bun is installed
if (!(Get-Command bun -ErrorAction SilentlyContinue)) {
    Write-Host "Bun not found. Installing Bun..." -ForegroundColor Yellow
    powershell -c "irm bun.sh/install.ps1 | iex"
    $env:PATH += ";$HOME\.bun\bin"
} else {
    Write-Host "Bun is already installed." -ForegroundColor Green
}

# 2. Install dependencies
Write-Host "Installing dependencies..." -ForegroundColor Cyan
bun install

# 3. Build the project
Write-Host "Building Kimi 2.6 Code..." -ForegroundColor Cyan
bun run build

# 4. Create kimi.exe copy for easier access
if (Test-Path "cli.exe") {
    Copy-Item cli.exe kimi.exe -Force
    Write-Host "Build successful! Created kimi.exe" -ForegroundColor Green
} else {
    Write-Host "Build failed or cli.exe not found." -ForegroundColor Red
    exit 1
}

# 5. Instructions for global access
$currentDir = Get-Location
Write-Host "`nInstallation Complete!" -ForegroundColor Green
Write-Host "To use Kimi from anywhere, run the following command to add this folder to your PATH:" -ForegroundColor Yellow
Write-Host "[Environment]::SetEnvironmentVariable(`"PATH`", `$env:PATH + `";$currentDir`", `"User`")" -ForegroundColor White
Write-Host "`nThen restart your terminal and type 'kimi' to start." -ForegroundColor Cyan
