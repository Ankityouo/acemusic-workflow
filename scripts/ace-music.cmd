@echo off
setlocal enabledelayedexpansion
title ACE Music
echo.
echo  ACE Music - detecting your GPU...
echo.
set "BIN=%USERPROFILE%\.local\bin"
set "VMAX=0"
for /f "usebackq tokens=1" %%M in (`nvidia-smi --query-gpu=memory.total --format=csv,noheader,nounits 2^>nul`) do (
  if %%M GTR !VMAX! set "VMAX=%%M"
)
if "%VMAX%"=="0" (
  echo  WARNING: could not detect GPU memory with nvidia-smi.
  echo  Starting the standard profile. If it runs out of memory,
  echo  use the 4 GB RAM mode script instead.
  echo.
  call "%BIN%\ace-music-ui.cmd"
  exit /b !errorlevel!
)
set /a VRAMGB=%VMAX% / 1024
echo  Detected %VRAMGB% GB of VRAM.
if %VRAMGB% GEQ 8 (
  echo  8 GB or more - starting the standard profile.
  echo.
  call "%BIN%\ace-music-ui.cmd"
) else (
  echo  Below 8 GB - starting the 4 GB VRAM + RAM hybrid profile.
  echo.
  call "%BIN%\ace-music-4gb-ram.cmd"
)
exit /b !errorlevel!