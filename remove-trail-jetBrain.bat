@echo off
REM ============================================================
REM  JetBrains Trial Reset Script
REM ============================================================

REM --- Delete eval folder and other.xml for each IDE ---
for %%I in ("WebStorm" "IntelliJ" "CLion" "Rider" "GoLand" "PhpStorm" "ReSharper" "PyCharm") do (
    for /d %%a in ("%USERPROFILE%\.%%~I*") do (
        if exist "%%a\config\eval" (
            rd /s /q "%%a\config\eval"
            echo Deleted eval: %%a\config\eval
        )
        if exist "%%a\config\options\other.xml" (
            del /q "%%a\config\options\other.xml"
            echo Deleted: %%a\config\options\other.xml
        )
    )
)

REM --- Delete JetBrains AppData folder ---
if exist "%APPDATA%\JetBrains" (
    rmdir /s /q "%APPDATA%\JetBrains"
    echo Deleted: %APPDATA%\JetBrains
)

REM --- Delete JavaSoft registry key ---
reg delete "HKEY_CURRENT_USER\Software\JavaSoft" /f
echo Registry key deleted.

echo Done.
pause
