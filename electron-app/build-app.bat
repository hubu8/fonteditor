@echo off
echo ============================================
echo   FontEditor Desktop App Build Script
echo ============================================
echo.

REM Get script directory
set SCRIPT_DIR=%~dp0
REM Get project root directory
cd /d %SCRIPT_DIR%..
set ROOT_DIR=%CD%
cd /d %SCRIPT_DIR%

echo [1/5] Navigate to project root...
cd /d %ROOT_DIR%
echo Current directory: %CD%
echo.

echo [2/5] Build FontEditor production version...
call npm run prod:node-old-version
if errorlevel 1 (
    echo Build failed! Please check the error.
    pause
    exit /b 1
)
echo Build completed!
echo.

echo [3/5] Copy build files to electron-app/fonteditor/...
echo Copying dist/ ...
xcopy /E /I /Y %ROOT_DIR%\dist %SCRIPT_DIR%fonteditor
echo Copying dep/ ...
xcopy /E /I /Y %ROOT_DIR%\dep %SCRIPT_DIR%fonteditor\dep
echo Copying font/ ...
xcopy /E /I /Y %ROOT_DIR%\font %SCRIPT_DIR%fonteditor\font
echo Files copied!
echo.

echo [4/5] Navigate to electron-app directory...
cd /d %SCRIPT_DIR%
echo Current directory: %CD%
echo.

REM Check and install dependencies
if not exist "node_modules" (
    echo Dependencies not found, installing...
    call npm install
    if errorlevel 1 (
        echo Dependency installation failed!
        pause
        exit /b 1
    )
    echo Dependencies installed!
)

echo [5/5] Packaging Electron app...
call npm run build
if errorlevel 1 (
    echo Packaging failed!
    pause
    exit /b 1
)
echo.

echo ============================================
echo   Build Completed!
echo ============================================
echo.
echo Executable files location:
echo - Portable: %SCRIPT_DIR%dist\FontEditor 2.3.1.exe
echo - Installer: %SCRIPT_DIR%dist\FontEditor Setup 2.3.1.exe
echo.
pause
