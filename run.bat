@echo off
cd /d "%~dp0"
if exist "build\OverdriveCore.exe" (
    echo ========================================================
    echo  Syncing Assets and Launching Overdrive Core
    echo ========================================================
    if not exist "build\assets" mkdir "build\assets"
    robocopy assets build\assets /E /NFL /NDL /NJH /NJS /nc /ns /np > nul
    cd build
    OverdriveCore.exe
    cd ..
) else (
    echo [ERROR] build\OverdriveCore.exe not found. Please run build.bat first.
    pause
)
