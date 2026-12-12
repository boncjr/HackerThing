$ErrorActionPreference = 'SilentlyContinue'
Add-Type -AssemblyName System.Windows.Forms
$screen = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
$half = [int][Math]::Floor($screen.Width / 2)
$rightWidth = $screen.Width - $half
$rows = [Math]::Max(25, [int][Math]::Floor($screen.Height / 16))
$leftCols = [Math]::Max(45, [int][Math]::Floor($half / 8))
$rightCols = [Math]::Max(45, [int][Math]::Floor($rightWidth / 8))
$interopType = @('using System;', 'using System.Runtime.InteropServices;', 'public static class HTWin {', ' [DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr h,int x,int y,int w,int z,bool r);', '}') -join [Environment]::NewLine
Add-Type -TypeDefinition $interopType
$alien = @'
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@%###*+++++++**###%@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@%*--..                 ..--*%@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@%++:                           :++%@@@@@@@@@@@@@@@
@@@@@@@@@@@@@%=.                                 .=%@@@@@@@@@@@@@
@@@@@@@@@@@@@**.                                   .*@@@@@@@@@@@@@
@@@@@@@@@@@%+::                                     ::+%@@@@@@@@@@
@@@@@@@@@@@*.                                         .*@@@@@@@@@@
@@@@@@@@@@#-                                           -#@@@@@@@@@@
@@@@@@@@@@=.                                           .=%@@@@@@@@@@
@@@@@@@@##:                                             :##@@@@@@@
@@@@@@@%++.                                             .++%@@@@@@
@@@@@@@%==.                                             .==%@@@@@@
@@@@@@@%**.       .-::..                   ..::- .**%@@@@@@
@@@@@@@@##::.%%@@@@@@%%*=:..           ..:=*%%@@@@@@%%.::##@@@@@@@@
@@@@@@@@@@%--*%@@@@@@@@@@@#-.         .-#@@@@@@@@@@@%*--%@@@@@@@@@@
@@@@@@@@@@@#--=*%@@@@@@@@@@@#-.     .-#@@@@@@@@@@@%*=--#@@@@@@@@@@@
@@@@@@@@@@@@##-.::+*#%%##*+==-.     .-==+*##%%#*+::. -##@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@+.                 .+@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@+.             .+@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@%+::       ::+%@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@@@@%*+++++*%@@@@@@@@@@@@@@@@@@@@@@@@@@
'@
$artLines = $alien -split [Environment]::NewLine
$artJson = ConvertTo-Json -InputObject $artLines -Compress
$artEncoded = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($artJson))
$alienPs = '$Host.UI.RawUI.BackgroundColor="Black"; $Host.UI.RawUI.ForegroundColor="Green"; Clear-Host; $art=ConvertFrom-Json ([Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("' + $artEncoded + '"))); foreach($line in $art){Write-Host $line -ForegroundColor Green}; Write-Host ""; Write-Host "LOCAL DEMO | no files created" -ForegroundColor Cyan; Write-Host "UPLINK | ascii.live is in the window beside this one" -ForegroundColor Magenta; Write-Host "Close this window to exit" -ForegroundColor Yellow'
$alienEncoded = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($alienPs))
$alienCommand = 'mode con: cols=' + $leftCols + ' lines=' + $rows + ' >nul & title HackerThing - alien & color 0A & cls & powershell.exe -NoLogo -NoProfile -NoExit -EncodedCommand ' + $alienEncoded
$asciiCommand = 'mode con: cols=' + $rightCols + ' lines=' + $rows + ' >nul & title ASCII.LIVE - live stream & color 0B & cls & echo ASCII.LIVE // LIVE STREAM & echo Close this Command Prompt window to stop. & curl.exe -N https://ascii.live/hacker'
$alienWindow = Start-Process -FilePath 'cmd.exe' -ArgumentList @('/d','/k',$alienCommand) -PassThru
$asciiWindow = Start-Process -FilePath 'cmd.exe' -ArgumentList @('/d','/k',$asciiCommand) -PassThru
Start-Sleep -Milliseconds 1000
if ($alienWindow.MainWindowHandle -ne [IntPtr]::Zero) { [HTWin]::MoveWindow($alienWindow.MainWindowHandle,0,0,$half,$screen.Height,$true) | Out-Null }
if ($asciiWindow.MainWindowHandle -ne [IntPtr]::Zero) { [HTWin]::MoveWindow($asciiWindow.MainWindowHandle,$half,0,$rightWidth,$screen.Height,$true) | Out-Null }
