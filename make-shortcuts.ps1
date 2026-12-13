# Creates the three ACE Music desktop shortcuts. Run via setup.cmd.
$ErrorActionPreference = 'Stop'
$ws = New-Object -ComObject WScript.Shell
$desktop = [Environment]::GetFolderPath('Desktop')
$bin = Join-Path $env:USERPROFILE '.local\bin'
$iconPath = Join-Path $env:USERPROFILE '.local\share\acemusic\acemusic-icon.ico'
$icon = if (Test-Path $iconPath) { $iconPath } else { $null }

$shortcuts = @(
  @{ Name = 'ACE Music';                  Target = Join-Path $bin 'ace-music-ui.cmd' },
  @{ Name = 'ACE Music (4GB - RAM mode)'; Target = Join-Path $bin 'ace-music-4gb-ram.cmd' },
  @{ Name = 'Stop ACE Music';             Target = Join-Path $bin 'ace-music-stop.cmd' }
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