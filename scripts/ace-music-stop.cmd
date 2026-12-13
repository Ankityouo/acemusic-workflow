@echo off
title Stop ACE Music
echo.
echo  Stopping ACE Music and freeing the GPU...
echo.
"%USERPROFILE%\.local\bin\acemusic.exe" service stop
echo.
echo  Done. You can close this window.
timeout /t 4 >nul
exit /b 0