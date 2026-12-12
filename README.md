# HackerThing

A colorful Windows console demo with an ASCII alien, live `ascii.live` animation, and three tiled side panels.

## Run without saving a script file

Open PowerShell and paste this one line:

```powershell
iex (irm https://raw.githubusercontent.com/boncjr/HackerThing/main/HackerThing.ps1)
```

PowerShell fetches the script into memory and evaluates it. The script itself does not create or delete files. Windows may still use its normal memory, cache, and paging mechanisms while it runs. The live ASCII panel streams from `ascii.live`, so that panel needs internet access.

Close the demo windows to exit. The file index panel is read-only and the event feed is simulated.
