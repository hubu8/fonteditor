@echo off
echo ============================================
echo   FontEditor 桌面应用一键构建
echo ============================================
echo.

REM 获取脚本所在目录
set SCRIPT_DIR=%~dp0
REM 获取项目根目录
cd /d %SCRIPT_DIR%..
set ROOT_DIR=%CD%
cd /d %SCRIPT_DIR%

echo 步骤 1/5: 进入项目根目录
cd /d %ROOT_DIR%
echo 当前目录: %CD%
echo.

echo 步骤 2/5: 构建 FontEditor 生产版本
call npm run prod:node-old-version
if errorlevel 1 (
    echo 构建失败，请检查错误信息
    pause
    exit /b 1
)
echo 构建完成!
echo.

echo 步骤 3/5: 复制构建文件到 electron-app/fonteditor/
echo 复制 dist/ 目录...
xcopy /E /I /Y %ROOT_DIR%\dist %SCRIPT_DIR%fonteditor
echo 复制 dep/ 目录...
xcopy /E /I /Y %ROOT_DIR%\dep %SCRIPT_DIR%fonteditor\dep
echo 复制 font/ 目录...
xcopy /E /I /Y %ROOT_DIR%\font %SCRIPT_DIR%fonteditor\font
echo 文件复制完成!
echo.

echo 步骤 4/5: 进入 electron-app 目录
cd /d %SCRIPT_DIR%
echo 当前目录: %CD%
echo.

echo 步骤 5/5: 打包 Electron 应用
call npm run build
if errorlevel 1 (
    echo 打包失败，请检查错误信息
    pause
    exit /b 1
)
echo.

echo ============================================
echo   构建完成!
echo ============================================
echo.
echo 可执行文件位置:
echo - 便携版: %SCRIPT_DIR%dist\FontEditor 2.3.1.exe
echo - 安装版: %SCRIPT_DIR%dist\FontEditor Setup 2.3.1.exe
echo.
pause
