@echo off
if "%~1"==":Main" goto :Main
if "%~1"==":FakePayload" goto :FakePayload

:: Calculate max character rows for full working-area height (assuming ~16px per row)
for /f %%i in ('powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; [math]::Floor([System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea.Height / 16)"') do set ROWS=%%i

:: Pack WindowSize (ROWS * 65536 + 90 columns) and set WindowPosition to 0 (X=0, Y=0)
set /a SIZE=(%ROWS% * 65536) + 90
reg add "HKCU\Console\TopLeftCmd" /v WindowPosition /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Console\TopLeftCmd" /v WindowSize /t REG_DWORD /d %SIZE% /f >nul
reg add "HKCU\Console\TopLeftCmd" /v ScreenBufferSize /t REG_DWORD /d %SIZE% /f >nul

:: Launch 1st window at top-left (0,0) spanning down to the bottom
start "TopLeftCmd" conhost.exe cmd.exe /c ""%~f0" :Main %ROWS%"

:: Clean up temporary registry entry
ping -n 1 -w 200 127.255.255.255 >nul
reg delete "HKCU\Console\TopLeftCmd" /f >nul 2>&1
exit /b

:Main
set "ROWS=%~2"
if "%ROWS%"=="" set "ROWS=60"
mode con: cols=90 lines=%ROWS%

for /f %%a in ('echo prompt $E^| cmd') do set "ESC=%%a"
color 0a

:: Original alien draw speed
set "DELAY=100000"

title root@main
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@%%###*+++++++**##%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@@%%*--..               ...- *%%@@@@@@@@@@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@@@@@@@%%++:                           ::+%%@@@@@@@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@@@@%%=.                                 .=%%%%@@@@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@@@@@%%=.                                 .=%%%%@@@@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@@**.                                     ..*@@@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@%%+::                                        :+%%@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@*.                                           .*@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@#-                                             -##@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@#-                                             -##@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@=.                                             .==@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@-                                               --@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@##:                                               ::#@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@%%++.                                               ..+%%@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@%%++.                                               ..+%%@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@%%==.                                               ..=%%@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@%%==.                                               ..=%%@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@%%**. %ESC%[97m-:::..                                 ..:::-%ESC%[92m ..*%%@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@##%ESC%[97m::%%@@@@@%%%%*=:..                    .:+**%%@@@@@%%:::%ESC%[92m%%@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@##%ESC%[97m::%%@@@@@%%%%*=:..                    .:+**%%@@@@@%%:::%ESC%[92m%%@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@%ESC%[97m-:*%%%%@@@@@@@@##=.               .==#@@@@@@@@@%%*:--%ESC%[92m@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@*%ESC%[97m--**@@@@@@@@@@@#-             -#@@@@@@@@@@@@*--**%ESC%[92m@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@#%ESC%[97m:--*@@@@@@@@@@@%%==.       ..=%%@@@@@@@@@@@**-:%ESC%[92m#@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@#%ESC%[97m-- =#@@@@@@@@@@@@+       ++@@@@@@@@@@@#=  -%ESC%[92m#@@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@@#%ESC%[97m-- =#@@@@@@@@@@@@+       ++@@@@@@@@@@@#=  -%ESC%[92m#@@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@@##%ESC%[97m-. ::+%%@@@@@@@@#-.   .-##@@@@@@@%%++: .--%ESC%[92m#@@@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@@@@@@+:    %ESC%[97m:--++*##*=.   .=**#*+==-:    %ESC%[92m:+@@@@@@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@@@@@@#--.                           ..-#@@@@@@@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@+.                         .++@@@@@@@@@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@+.                         .++@@@@@@@@@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@@%%=..                    .=%%@@@@@@@@@@@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@##-.               .--#@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@%%+::          :+%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@%%*+++++*%%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
for /L %%i in (1,1,%DELAY%) do rem
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@%%*+++++*%%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
echo @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

echo %ESC%[91m==================================================================================%ESC%[92m
echo %ESC%[91m  [CRITICAL BREACH] SYSTEM COMPROMISED // HOST: %COMPUTERNAME% // USER: %USERNAME%%ESC%[92m
echo %ESC%[91m==================================================================================%ESC%[92m
echo %ESC%[96m  ◈ SIGNAL  : ONLINE       ▸ ROUTE   : ENCRYPTED       ⌁ NODE : LOCAL%ESC%[92m
echo %ESC%[95m  ├─ LINK   : STABLE        ├─ UPTIME : %TIME%          ├─ MODE : MONITOR%ESC%[92m
echo %ESC%[96m  ├─ BUFFER : SYNCHRONIZED  ├─ PACKETS: %RANDOM%        ├─ STATUS: READY%ESC%[92m
echo %ESC%[93m  ├─ SCAN   : COMPLETE      ├─ CHANNEL: SECURE         ├─ ALERT : NONE%ESC%[92m
echo %ESC%[96m  ├─ TRACE  : ACTIVE        ├─ LATENCY: 0.%RANDOM:~-2% ms     ├─ BUILD : NX-01%ESC%[92m
echo %ESC%[95m  ◈ SYSTEM MONITOR  ▰▰▰▰▰▰▰▰▰▰ 100%%      [ PRESS ANY KEY TO CONTINUE ]%ESC%[92m
echo.

:: Lock rows 1-42 and restrict scrolling strictly to rows 43 through %ROWS%
<nul set /p "=%ESC%[43;%ROWS%r%ESC%[43;1H"

:: Tile the three side windows in a right-side column using the current display size.
for /f "tokens=1,2 delims=," %%a in ('powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; $r=[System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea; $x=[math]::Max(0,$r.Width-680); $h=[math]::Floor($r.Height/3); Write-Output ($x.ToString()+','+$h.ToString())"') do set "X=%%a"&set "TILEH=%%b"
set /a TILE1Y=0
set /a TILE2Y=TILEH
set /a TILE3Y=TILEH*2
set /a TILE1POS=(TILE1Y*65536)+X
set /a TILE2POS=(TILE2Y*65536)+X
set /a TILE3POS=(TILE3Y*65536)+X

:: ---------------------------------------------------------
:: WINDOW 2: Top-Right (ascii.live/hacker)
:: ---------------------------------------------------------
reg add "HKCU\Console\TopRightCmd" /v WindowPosition /t REG_DWORD /d %TILE1POS% /f >nul
reg add "HKCU\Console\TopRightCmd" /v WindowSize /t REG_DWORD /d 0x00180078 /f >nul
start "TopRightCmd" /d "C:\" conhost.exe cmd.exe /k "title root-admin@secondary & chcp 65001 ^>nul & color 0b & echo ╔══════════════════════════════════════════════════════════════╗ & echo ║  ◈ UPLINK MONITOR  //  LIVE SIGNAL                     ║ & echo ╠══════════════════════════════════════════════════════════════╣ & echo ║  ROUTE: ENCRYPTED   STATUS: CONNECTED   NODE: REMOTE       ║ & echo ╚══════════════════════════════════════════════════════════════╝ & curl ascii.live/hacker"
ping -n 1 -w 150 127.255.255.255 >nul
reg delete "HKCU\Console\TopRightCmd" /f >nul 2>&1

:: ---------------------------------------------------------
:: WINDOW 3: Middle-Right (Infinite System32 Tree Scan)
:: ---------------------------------------------------------
reg add "HKCU\Console\MidRightCmd" /v WindowPosition /t REG_DWORD /d %TILE2POS% /f >nul
reg add "HKCU\Console\MidRightCmd" /v WindowSize /t REG_DWORD /d 0x00180078 /f >nul
start "MidRightCmd" /d "C:\" conhost.exe cmd.exe /k "title sys@inject-stream & chcp 65001 ^>nul & color 0e & echo ╔══════════════════════════════════════════════════════════════╗ & echo ║  ▣ FILESYSTEM TRACE  //  INDEXED VIEW                  ║ & echo ╠══════════════════════════════════════════════════════════════╣ & echo ║  SCOPE: SYSTEM32   MODE: READ-ONLY   REFRESH: 3 SEC         ║ & echo ╚══════════════════════════════════════════════════════════════╝ & for /L %%n in (1,1,999999) do @(dir /b C:\Windows\System32 ^| findstr /i /r ".*\.exe$" ^| more)"
ping -n 1 -w 150 127.255.255.255 >nul
reg delete "HKCU\Console\MidRightCmd" /f >nul 2>&1

:: ---------------------------------------------------------
:: WINDOW 4: Bottom-Right (Fake Encryption / Exfiltration Loop)
:: ---------------------------------------------------------
reg add "HKCU\Console\BotRightCmd" /v WindowPosition /t REG_DWORD /d %TILE3POS% /f >nul
reg add "HKCU\Console\BotRightCmd" /v WindowSize /t REG_DWORD /d 0x00180078 /f >nul
start "BotRightCmd" conhost.exe cmd.exe /c ""%~f0" :FakePayload"
ping -n 1 -w 150 127.255.255.255 >nul
reg delete "HKCU\Console\BotRightCmd" /f >nul 2>&1

:: ---------------------------------------------------------
:: Leave the alien display in place without scrolling text below it
pause
rem Launch a foreground scrolling pane under the alien window.
:: Derive rows from the working area so the pane adapts to screen height.
for /f %%i in ('powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; [math]::Floor([System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea.Height / 16)"') do set LOGTOTAL=%%i
set /a LOGROWS=LOGTOTAL-42
if %LOGROWS% LSS 5 set LOGROWS=5
set /a LOGY=42*16
set /a LOGSIZE=(%LOGROWS% * 65536) + 90
set /a LOGPOS=(%LOGY% * 65536)
reg add "HKCU\Console\AlienLogPane" /v WindowPosition /t REG_DWORD /d %LOGPOS% /f >nul
reg add "HKCU\Console\AlienLogPane" /v WindowSize /t REG_DWORD /d %LOGSIZE% /f >nul
reg add "HKCU\Console\AlienLogPane" /v ScreenBufferSize /t REG_DWORD /d %LOGSIZE% /f >nul
start "AlienLogPane" conhost.exe cmd.exe /c ""%~f0" :ScrollPane %LOGROWS%"
ping -n 1 -w 200 127.255.255.255 >nul
reg delete "HKCU\Console\AlienLogPane" /f >nul 2>&1
exit /b

:ScrollPane
mode con: cols=90 lines=%~2
chcp 65001 >nul
for /f %%a in ('echo prompt $E^| cmd') do set "ESC=%%a"
color 0b
title ◈ N E O N   N E T   //   LIVE FEED
cls
echo %ESC%[96m╔══════════════════════════════════════════════════════════════════════════════════════════╗
echo ║  ◈ N E O N   N E T   ║  LIVE SIGNAL MONITOR  ║  NODE: %COMPUTERNAME% ║
echo ╠══════════════════════════════════════════════════════════════════════════════════════════╣
echo ║  [LINK] SECURE CHANNEL ESTABLISHED     [ROUTE] %ESC%[95m172.16.%RANDOM:~-2%.%RANDOM:~-2%%ESC%[96m     [MODE] STREAMING ║
echo ╚══════════════════════════════════════════════════════════════════════════════════════════╝%ESC%[0m
echo.
:ScrollLoop
set /a "KIND=%RANDOM% %% 6"
if %KIND%==0 echo %ESC%[92m[%TIME%]  ▸ PACKET ROUTED     %ESC%[97m0x%RANDOM%%RANDOM%  %ESC%[92m[✓]%ESC%[0m
if %KIND%==1 echo %ESC%[96m[%TIME%]  ⌁ SIGNAL TRACE      %ESC%[95mNODE-%RANDOM%  ▰▰▰▰▱ 84%%%ESC%[0m
if %KIND%==2 echo %ESC%[93m[%TIME%]  ◉ CACHE SYNC        %ESC%[97mBLOCK_%RANDOM%.DAT  %ESC%[93m[OK]%ESC%[0m
if %KIND%==3 echo %ESC%[95m[%TIME%]  ⟡ ROUTE OPTIMIZED   %ESC%[96mHOP-%RANDOM%  LATENCY 0.%RANDOM:~-2%ms%ESC%[0m
if %KIND%==4 echo %ESC%[92m[%TIME%]  ▣ ENCRYPTION       %ESC%[97mAES-256-GCM  %ESC%[92m[ACTIVE]%ESC%[0m
if %KIND%==5 echo %ESC%[91m[%TIME%]  ⚠ ANOMALY SCAN      %ESC%[97mNO THREATS  %ESC%[91m[CLEARED]%ESC%[0m
for /L %%i in (1,1,700) do rem
goto :ScrollLoop

:FakePayload
title net@exfil-daemon [CRITICAL]
chcp 65001 >nul
color 0c
echo ╔════════════════════════════════════════════════════════════════════════════╗
echo ║  ⚠  CRITICAL EVENT STREAM  //  ENCRYPTION SIMULATOR                     ║
echo ╠════════════════════════════════════════════════════════════════════════════╣
echo ║  ◈ SESSION: LOCAL DEMO     ▸ STATUS: RUNNING     ⌁ FEED: LIVE           ║
echo ╚════════════════════════════════════════════════════════════════════════════╝
echo.
ping -n 1 -w 200 127.255.255.255 >nul
color 0a
:LoopPayload
echo [%TIME%] INJECTING HEX BLOCK: 0x%RANDOM%%RANDOM% -^> 0x%RANDOM%%RANDOM% [OK]
echo [%TIME%] BYPASSING DEFENDER SANDBOX... PID %RANDOM% HOOKED
echo [%TIME%] UPLOADING PACKET #%RANDOM% TO 185.220.101.%RANDOM:~-2%:4444 ...
for /L %%i in (1,1,2000) do rem
goto :LoopPayload