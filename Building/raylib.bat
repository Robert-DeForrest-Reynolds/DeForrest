@ECHO off
setlocal enabledelayedexpansion

set "RAYLIB_ZIP=raylib-6.0_win64_mingw-w64.zip"
set "RAYLIB_URL=https://github.com/raysan5/raylib/releases/download/6.0/%RAYLIB_ZIP%"
set "RAYLIB_SHA256=69688e025812c8132634c609c30938eda4a3fa14d63c4031108873a4d797e2d3"

if "%~1"=="" (
    ECHO Raylib Installer sub-called; already in proper path.
)


call w64devkit


@REM Install Raylib
if not exist "%RAYLIB_ZIP%" (
    ECHO No Raylib 6.0 detected, installing now.
    cmd /c "curl -LO %RAYLIB_URL%"
    if errorlevel 1 (
        ECHO Error: Failed to download Raylib 6.0. Probably just try again.
        exit /b 1
    )

    ECHO ---
    ECHO Validating Raylib's SHA256
    call "%~dp0checksum" "%RAYLIB_ZIP%" "%RAYLIB_SHA256%"
    if errorlevel 1 (
        ECHO checksum failed
        exit /b 1
    )

    ECHO ---
    ECHO Extracting Raylib...
    mkdir Raylib
    tar xf "%RAYLIB_ZIP%" -C Raylib --strip-components=1

    ECHO ---
    ECHO Deleting Raylib zip
    del %RAYLIB_ZIP%
) else (
    ECHO Existing Raylib 6.0 detected.
)
