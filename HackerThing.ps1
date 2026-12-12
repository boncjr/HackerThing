$ErrorActionPreference = 'SilentlyContinue'
Add-Type -AssemblyName System.Windows.Forms
$screen = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
$half = [int][Math]::Floor($screen.Width / 2)
$rightWidth = $screen.Width - $half
$rows = [Math]::Max(40, [int][Math]::Floor($screen.Height / 16))
$cols = 90
Add-Type @"
using System;
using System.Runtime.InteropServices;
public static class HTWin {
 [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
 [DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr h,int x,int y,int w,int z,bool r);
}
"@
$child = '$half=' + $half + '; $rightWidth=' + $rightWidth + '; $screenHeight=' + $screen.Height + "`n" + @'
$Host.UI.RawUI.WindowTitle = 'ascii.live - live animation'
$Host.UI.RawUI.ForegroundColor = 'Cyan'
$Host.UI.RawUI.BackgroundColor = 'Black'
try { $Host.UI.RawUI.BufferSize = [Management.Automation.Host.Size]::new(90,60); $Host.UI.RawUI.WindowSize = [Management.Automation.Host.Size]::new(90,45) } catch {}
Add-Type @"
using System;
using System.Runtime.InteropServices;
public static class HTChildWin {
 [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
 [DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr h,int x,int y,int w,int z,bool r);
}
"@
[HTChildWin]::MoveWindow([HTChildWin]::GetConsoleWindow(),$half,0,$rightWidth,$screenHeight,$true) | Out-Null
Clear-Host
Write-Host 'ASCII.LIVE // LIVE STREAM' -ForegroundColor Cyan
Write-Host 'Streaming animation from ascii.live. Close this window to stop.' -ForegroundColor DarkGray
Write-Host ''
curl.exe -N https://ascii.live/hacker
'@
$encoded = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($child))
Start-Process -FilePath 'powershell.exe' -ArgumentList @('-NoProfile','-NoExit','-EncodedCommand',$encoded) | Out-Null
Start-Sleep -Milliseconds 800
try { $Host.UI.RawUI.BufferSize = [Management.Automation.Host.Size]::new($cols,$rows); $Host.UI.RawUI.WindowSize = [Management.Automation.Host.Size]::new($cols,$rows) } catch {}
[HTWin]::MoveWindow([HTWin]::GetConsoleWindow(),0,0,$half,$screen.Height,$true) | Out-Null
$Host.UI.RawUI.WindowTitle = 'HackerThing - local demo'
$Host.UI.RawUI.ForegroundColor = 'Green'
$Host.UI.RawUI.BackgroundColor = 'Black'
Clear-Host
$alien = @'
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@%###*+++++++**###%@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@%*--..                 ..--*%@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@%++:                           :++%@@@@@@@@@@@@@@@
@@@@@@@@@@@@@%=.                                 .=%@@@@@@@@@@@@@
@@@@@@@@@@@@@**.                                   .*@@@@@@@@@@@@@
@@@@@@@@@@@%+::                                     ::+%@@@@@@@@@@@
@@@@@@@@@@@*.                                         .*@@@@@@@@@@
@@@@@@@@@@#-                                           -#@@@@@@@@@@
@@@@@@@@@@=.                                           .=@@@@@@@@@@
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
foreach ($line in $alien -split [Environment]::NewLine) { Write-Host $line }
Write-Host ''
Write-Host 'LOCAL DEMO  |  no script files created' -ForegroundColor Cyan
Write-Host 'UPLINK      |  ascii.live stream is in the window beside this one' -ForegroundColor Magenta
Write-Host 'EXIT        |  close either window' -ForegroundColor Yellow
