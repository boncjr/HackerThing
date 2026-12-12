# HackerThing

A two-window console demo: an ASCII alien beside the live `ascii.live` animation. Both demo panes open as Command Prompt windows.

## Run from Command Prompt without saving a script file

Open Command Prompt and paste:

```cmd
powershell.exe -NoProfile -Command "iex ((irm https://raw.githubusercontent.com/boncjr/HackerThing/main/HackerThing.ps1) | Out-String)"
```

PowerShell fetches the script into memory; it creates no script files. The alien and live animation open in separate Command Prompt windows and are arranged side by side for the current display. The live animation streams from `ascii.live` and needs internet access. Close either demo window to exit.
