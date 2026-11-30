setlocal
set "FILE_PATH=%~1"
set "EXPECTED_SHA256=%~2"
set "ACTUAL_SHA256="

for /f "skip=1 tokens=*" %%A in ('certutil -hashfile "%FILE_PATH%" SHA256') do (
    if not defined ACTUAL_SHA256 (
        set "ACTUAL_SHA256=%%A"
        set "ACTUAL_SHA256=!ACTUAL_SHA256: =!"
    )
)

ECHO Expected SHA: %EXPECTED_SHA256%
ECHO Actual SHA:   %ACTUAL_SHA256%

if /i "%ACTUAL_SHA256%"=="%EXPECTED_SHA256%" (
    ECHO SHA256 valid.
    exit /b 0
) else (
    ECHO SHA256 mismatch.
    exit /b 1
)
