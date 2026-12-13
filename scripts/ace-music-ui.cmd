@echo off
title ACE Music V1 Flash
echo.
echo  Starting ACE Music - loading the models on your GPU.
echo  This can take a moment the first time...
echo.
REM Make sure this shortcut starts ITS OWN service with the fast default profile
set "ACE=%USERPROFILE%\.local\bin\acemusic.exe"
set "CFG=%USERPROFILE%\.config\acemusic\service.json"
"%ACE%" service stop >nul 2>&1
"%ACE%" service start
if errorlevel 1 (
  echo.
  echo  ACE Music could not be started. See the messages above.
  pause
  exit /b 1
)
REM Open the address the service actually reports, never a guessed port
set "URL=http://127.0.0.1:23765"
for /f "usebackq delims=" %%u in (`powershell -NoProfile -Command "$j = Get-Content '%CFG%' -Raw -ErrorAction SilentlyContinue | ConvertFrom-Json; if ($j.url) { $j.url } else { 'http://127.0.0.1:23765' }"`) do set "URL=%%u"
start "" "%URL%"
exit /b 0