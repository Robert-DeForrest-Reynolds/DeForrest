@ECHO off
setlocal enabledelayedexpansion

set "INSTALLER=w64devkit-x64-2.11.0.7z.exe"
set "URL=https://github.com/skeeto/w64devkit/releases/download/v2.11.0/%INSTALLER%"
set "SHA256=54c2bb9962e8a30c8270e34c5efc3d5fee579f53087fa7d435b95fbba2af7b2b"

if "%~1"=="" (
    ECHO w64devkit installer sub-called; already in proper path.
)

@REM Install w64devkit & MINGW64
if not exist "w64devkit" (
    ECHO No w64devkit detected, downloading w64devkit self-extracting archive.
    cmd /c "curl -LO %URL%"
    if errorlevel 1 (
        ECHO Error: Failed to download w64devkit installer. Probably just try again.
        exit /b 1
    )

    ECHO ---
    ECHO Validating w64devkit's SHA256
    call checksum "%INSTALLER%" "%SHA256%"
    if errorlevel 1 (
        ECHO checksum failed
        exit /b 1
    )

    ECHO ---
    ECHO Running w64devkit Installer
    %INSTALLER% -y
    if errorlevel 1 (
        ECHO Error: w64devkit installer failed.
        exit /b 1
    )

    ECHO ---
    ECHO Removing w64devkit Installer
    del %INSTALLER%
) else (
    ECHO Existing w64devkit detected.
)
