$ErrorActionPreference = 'SilentlyContinue'
Add-Type -AssemblyName System.Windows.Forms
$screen = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
$w = $screen.Width; $h = $screen.Height
$sideW = [Math]::Max(560, [Math]::Min(760, [int]($w * .38)))
$leftW = $w - $sideW
$cellW = 8; $cellH = 16
$sideCols = [Math]::Max(60, [Math]::Min(100, [int]($sideW / $cellW)))
$sideRows = [Math]::Max(12, [int]($h / $cellH / 3))
$leftCols = [Math]::Max(86, [Math]::Min(100, [int]($leftW / $cellW)))
$leftRows = [Math]::Max(48, [int]($h / $cellH))
$code = @'
using System;
using System.Runtime.InteropServices;
public static class Win {
 [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
 [DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr h,int x,int y,int w,int z,bool r);
}
'@
Add-Type $code
function Set-ConsoleLayout($x,$y,$width,$height,$cols,$rows) {
  try { $Host.UI.RawUI.BufferSize = [Management.Automation.Host.Size]::new($cols,$rows); $Host.UI.RawUI.WindowSize = [Management.Automation.Host.Size]::new($cols,$rows) } catch {}
  [Win]::MoveWindow([Win]::GetConsoleWindow(),$x,$y,$width,$height,$true) | Out-Null
}
function Start-Pane($title,$color,$x,$y,$width,$height,$cols,$rows,$body) {
  $src = "`$Host.UI.RawUI.WindowTitle='$title'; try {`$Host.UI.RawUI.BufferSize=[Management.Automation.Host.Size]::new($cols,$rows);`$Host.UI.RawUI.WindowSize=[Management.Automation.Host.Size]::new($cols,$rows)} catch {}; Add-Type 'using System;using System.Runtime.InteropServices;public static class W{[DllImport(`"kernel32.dll`")]public static extern IntPtr GetConsoleWindow();[DllImport(`"user32.dll`")]public static extern bool MoveWindow(IntPtr h,int x,int y,int w,int z,bool r);}'; [W]::MoveWindow([W]::GetConsoleWindow(),$x,$y,$width,$height,`$true)|Out-Null; $body"
  $encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($src))
  Start-Process powershell.exe -ArgumentList @('-NoProfile','-NoExit','-EncodedCommand',$encoded) | Out-Null
}
$paneH=[int]($h/3); $panePxRows=[Math]::Max(10,[int]($paneH/$cellH))
$uplink = @'
chcp 65001 >$null; $Host.UI.RawUI.ForegroundColor='Cyan'; Clear-Host; Write-Host '╔══════════════════════════════════════════════════════╗'; Write-Host '║  ◈ UPLINK // LIVE ASCII SIGNAL                     ║'; Write-Host '╚══════════════════════════════════════════════════════╝'; curl.exe -N https://ascii.live/hacker
'@
$files = @'
chcp 65001 >$null; $Host.UI.RawUI.ForegroundColor='Yellow'; Clear-Host; Write-Host '╔══════════════════════════════════════════════════════╗'; Write-Host '║  ▣ LOCAL FILE INDEX // READ ONLY                   ║'; Write-Host '╚══════════════════════════════════════════════════════╝'; while($true){Get-ChildItem $env:windir\System32 -File | Select-Object -First 12 -ExpandProperty Name; Start-Sleep 3; Clear-Host}
'@
$telemetry = @'
chcp 65001 >$null; $Host.UI.RawUI.ForegroundColor='Magenta'; Clear-Host; Write-Host '╔══════════════════════════════════════════════════════╗'; Write-Host '║  ◈ DEMO EVENT FEED // SIMULATED                    ║'; Write-Host '╚══════════════════════════════════════════════════════╝'; while($true){Write-Host "[$(Get-Date -Format T)]  ◈ SIGNAL $((Get-Random))  ▸ STATUS: DEMO"; Start-Sleep -Milliseconds 500}
'@
Start-Pane 'root-admin@uplink' 'Cyan' $leftW 0 $sideW $paneH $sideCols $panePxRows $uplink
Start-Sleep -Milliseconds 350
Start-Pane 'sys@local-index' 'Yellow' $leftW $paneH $sideW $paneH $sideCols $panePxRows $files
Start-Sleep -Milliseconds 350
Start-Pane 'demo@event-feed' 'Magenta' $leftW ($paneH*2) $sideW ($h-$paneH*2) $sideCols $panePxRows $telemetry
Set-ConsoleLayout 0 0 $leftW $h $leftCols $leftRows
$Host.UI.RawUI.WindowTitle='HackerThing // LOCAL DEMO'
$Host.UI.RawUI.ForegroundColor='Green'
Clear-Host
$alien=@'
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@@@@@@%###*+++++++**###%@@@@@@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@@@@%*--..                 ..--*%@@@@@@@@@@@@@@@@@@
@@@@@@@@@@@@@@@%++:                           :++%@@@@@@@@@@@@@@@
@@@@@@@@@@@@@%=.                                 .=%@@@@@@@@@@@@@
@@@@@@@@@@@@@**.                                   .*@@@@@@@@@@@@@
@@@@@@@@@@@%+::                                     ::+%@@@@@@@@@@@
@@@@@@@@@@@*.                                         .*@@@@@@@@@@@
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
foreach($line in $alien -split "`n"){Write-Host $line.TrimEnd("`r")}
Write-Host ''
Write-Host '  ◈ LOCAL DEMO  |  no files written  |  Ctrl+C to exit' -ForegroundColor Cyan
Write-Host '  ▸ UPLINK: ascii.live  |  INDEX: read-only  |  FEED: simulated' -ForegroundColor Magenta
Start-Sleep -Seconds 2
Write-Host '  ✓ All panes are live. Close the windows to end the demo.' -ForegroundColor Yellow
