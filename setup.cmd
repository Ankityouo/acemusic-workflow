@echo off
setlocal
title ACE Music workflow setup
echo.
echo  Installing ACE Music desktop workflow...
echo.
set "BIN=%USERPROFILE%\.local\bin"
if not exist "%BIN%" mkdir "%BIN%"
copy /y "%~dp0scripts\ace-music.cmd" "%BIN%\" >nul
copy /y "%~dp0scripts\ace-music-ui.cmd" "%BIN%\" >nul
copy /y "%~dp0scripts\ace-music-4gb-ram.cmd" "%BIN%\" >nul
copy /y "%~dp0scripts\ace-music-stop.cmd" "%BIN%\" >nul
if errorlevel 1 (
  echo  Failed to copy scripts to %BIN%
  pause
  exit /b 1
)
echo  Scripts installed to %BIN%
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0make-shortcuts.ps1"
echo.
echo  Done! Look for "ACE Music" on your desktop.
echo  It auto-detects your GPU: 8 GB or more VRAM uses the standard
echo  profile, less than 8 GB uses the 4 GB RAM hybrid mode.
echo  (The first run downloads the models - about 9 GB.)
pause
exit /b 0