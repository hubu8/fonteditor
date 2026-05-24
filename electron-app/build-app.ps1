# FontEditor Desktop App - Build Script

# Temporarily allow local scripts to run
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  FontEditor Desktop App Build Script" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Get current script directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
# Get project root directory (parent directory)
$rootPath = Split-Path -Parent $scriptPath

Write-Host "[1/5] Navigate to project root..." -ForegroundColor Yellow
Set-Location $rootPath
Write-Host "Current directory: $(Get-Location)" -ForegroundColor Gray
Write-Host ""

Write-Host "[2/5] Build FontEditor production version..." -ForegroundColor Yellow
npm run prod:node-old-version
if ($LASTEXITCODE -ne 0) {
    Write-Host "Build failed! Please check the error." -ForegroundColor Red
    exit $LASTEXITCODE
}
Write-Host "Build completed!" -ForegroundColor Green
Write-Host ""

Write-Host "[3/5] Copy build files to electron-app/fonteditor/..." -ForegroundColor Yellow
Write-Host "Copying dist/ ..." -ForegroundColor Gray
Copy-Item -Path dist -Destination $scriptPath\fonteditor -Recurse -Force
Write-Host "Copying dep/ ..." -ForegroundColor Gray
Copy-Item -Path dep -Destination $scriptPath\fonteditor\dep -Recurse -Force
Write-Host "Copying font/ ..." -ForegroundColor Gray
Copy-Item -Path font -Destination $scriptPath\fonteditor\font -Recurse -Force
Write-Host "Files copied!" -ForegroundColor Green
Write-Host ""

Write-Host "[4/5] Navigate to electron-app directory..." -ForegroundColor Yellow
Set-Location $scriptPath
Write-Host "Current directory: $(Get-Location)" -ForegroundColor Gray
Write-Host ""

# Check and install dependencies
if (-not (Test-Path "node_modules")) {
    Write-Host "Dependencies not found, installing..." -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Dependency installation failed!" -ForegroundColor Red
        exit $LASTEXITCODE
    }
    Write-Host "Dependencies installed!" -ForegroundColor Green
}

Write-Host "[5/5] Packaging Electron app..." -ForegroundColor Yellow
npm run build
if ($LASTEXITCODE -ne 0) {
    Write-Host "Packaging failed!" -ForegroundColor Red
    exit $LASTEXITCODE
}
Write-Host ""

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Build Completed!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Executable files location:" -ForegroundColor Yellow
Write-Host "- Portable: $scriptPath\dist\FontEditor 2.3.1.exe" -ForegroundColor Gray
Write-Host "- Installer: $scriptPath\dist\FontEditor Setup 2.3.1.exe" -ForegroundColor Gray
Write-Host ""
