@echo off
setlocal
title ACE Music - 4GB VRAM + RAM mode
echo.
echo  ACE Music - 4 GB VRAM profile (VRAM + RAM hybrid)
echo  =================================================
echo   - language model: minimal GPU footprint, staged
echo   - DiT and audio decoder: hybrid - as much as fits in VRAM,
echo  the rest stays in RAM and is streamed over PCIe by the GPU
echo   - separate library from the main shortcut
echo.

for /f %%R in ('powershell -NoProfile -Command "[math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB)"') do set RAMGB=%%R
if not defined RAMGB set RAMGB=0
echo  Detected system RAM: %RAMGB% GB
if %RAMGB% LSS 16 (
  echo  WARNING: this mode keeps the audio models in RAM.
  echo  16 GB of RAM or more is recommended, and a big pagefile helps.
  echo.
)

REM ---- 4 GB VRAM switches (kept even when set to 0/1) ----
set ACEMUSIC_LOW_VRAM=1
set ACEMUSIC_SPLIT_VOCAB=1
set ACEMUSIC_DECODER_HALF=1
REM Audio models may use up to 4 GiB of VRAM; the rest of their weights stay in RAM
set ACEMUSIC_AUDIO_VRAM_GIB=4

if not exist "%USERPROFILE%\.local\share\acemusic\models\lm-int4" (
  echo  Note: the INT4 language model is not installed here, so the LM uses
  echo  the installed INT8 weights. On a real 4 GB card, INT4 fits better:
  echo  acemusic download --precision int4
  echo  (nothing is downloaded by this shortcut)
  echo.
)

REM Make sure this shortcut starts ITS OWN service with the 4 GB profile
set "ACE=%USERPROFILE%\.local\bin\acemusic.exe"
set "CFG=%USERPROFILE%\.config\acemusic\service.json"
set "OUT=%USERPROFILE%\Music\ACE Music (4GB RAM mode)"
"%ACE%" service stop >nul 2>&1
"%ACE%" service start --staged --port 23766 --out "%OUT%"
if errorlevel 1 (
  echo.
  echo  ACE Music could not be started in 4 GB mode. See the messages above.
  pause
  exit /b 1
)
REM Open the address the service actually reports, never a guessed port
set "URL=http://127.0.0.1:23766"
for /f "usebackq delims=" %%u in (`powershell -NoProfile -Command "$j = Get-Content '%CFG%' -Raw -ErrorAction SilentlyContinue | ConvertFrom-Json; if ($j.url) { $j.url } else { 'http://127.0.0.1:23766' }"`) do set "URL=%%u"
start "" "%URL%"
exit /b 0