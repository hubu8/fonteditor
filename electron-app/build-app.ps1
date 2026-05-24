# 一键构建 FontEditor 桌面应用程序
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  FontEditor 桌面应用一键构建" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# 获取当前脚本所在目录
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
# 获取项目根目录（父目录）
$rootPath = Split-Path -Parent $scriptPath

Write-Host "步骤 1/5: 进入项目根目录" -ForegroundColor Yellow
Set-Location $rootPath
Write-Host "当前目录: $(Get-Location)" -ForegroundColor Gray
Write-Host ""

Write-Host "步骤 2/5: 构建 FontEditor 生产版本" -ForegroundColor Yellow
npm run prod:node-old-version
if ($LASTEXITCODE -ne 0) {
    Write-Host "构建失败，请检查错误信息" -ForegroundColor Red
    exit $LASTEXITCODE
}
Write-Host "构建完成!" -ForegroundColor Green
Write-Host ""

Write-Host "步骤 3/5: 复制构建文件到 electron-app/fonteditor/" -ForegroundColor Yellow
Write-Host "复制 dist/ 目录..." -ForegroundColor Gray
Copy-Item -Path dist -Destination $scriptPath\fonteditor -Recurse -Force
Write-Host "复制 dep/ 目录..." -ForegroundColor Gray
Copy-Item -Path dep -Destination $scriptPath\fonteditor\dep -Recurse -Force
Write-Host "复制 font/ 目录..." -ForegroundColor Gray
Copy-Item -Path font -Destination $scriptPath\fonteditor\font -Recurse -Force
Write-Host "文件复制完成!" -ForegroundColor Green
Write-Host ""

Write-Host "步骤 4/5: 进入 electron-app 目录" -ForegroundColor Yellow
Set-Location $scriptPath
Write-Host "当前目录: $(Get-Location)" -ForegroundColor Gray
Write-Host ""

Write-Host "步骤 5/5: 打包 Electron 应用" -ForegroundColor Yellow
npm run build
if ($LASTEXITCODE -ne 0) {
    Write-Host "打包失败，请检查错误信息" -ForegroundColor Red
    exit $LASTEXITCODE
}
Write-Host ""

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  构建完成!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "可执行文件位置:" -ForegroundColor Yellow
Write-Host "- 便携版: $scriptPath\dist\FontEditor 2.3.1.exe" -ForegroundColor Gray
Write-Host "- 安装版: $scriptPath\dist\FontEditor Setup 2.3.1.exe" -ForegroundColor Gray
Write-Host ""
