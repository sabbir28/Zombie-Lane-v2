@echo off
rem Rebuild and sign Zombie Lane APK from recovered\fixed-apktool
where py >nul 2>nul
if %errorlevel%==0 (
  py "%~dp0rebuild.py" %*
) else (
  where python >nul 2>nul
  if errorlevel 1 (
    echo Python is not installed or not in PATH.
    exit /b 1
  ) else (
    python "%~dp0rebuild.py" %*
  )
)
if %errorlevel% neq 0 pause
