# Creates the ACE Music desktop shortcuts. Run via setup.cmd.
$ErrorActionPreference = 'Stop'
$ws = New-Object -ComObject WScript.Shell
$desktop = [Environment]::GetFolderPath('Desktop')
$bin = Join-Path $env:USERPROFILE '.local\bin'
$iconPath = Join-Path $env:USERPROFILE '.local\share\acemusic\acemusic-icon.ico'
$icon = if (Test-Path $iconPath) { $iconPath } else { $null }

# One start shortcut for every GPU: ace-music.cmd detects VRAM at runtime
# and routes to the standard profile (>= 8 GB) or the 4 GB hybrid profile.
$shortcuts = @(
  @{ Name = 'ACE Music';      Target = Join-Path $bin 'ace-music.cmd' },
  @{ Name = 'Stop ACE Music'; Target = Join-Path $bin 'ace-music-stop.cmd' }
)

foreach ($s in $shortcuts) {
  $lnk = Join-Path $desktop ($s.Name + '.lnk')
  $sc = $ws.CreateShortcut($lnk)
  $sc.TargetPath = Join-Path $env:SystemRoot 'System32\cmd.exe'
  $sc.Arguments = '/c ""' + $s.Target + '""'
  $sc.WorkingDirectory = $bin
  if ($icon) { $sc.IconLocation = $icon + ',0' }
  $sc.Save()
  Write-Host ('  Created shortcut: ' + $lnk)
}
Write-Host 'Shortcuts ready.'