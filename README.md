# HackerThing

A two-window Windows console demo: an ASCII alien beside the live `ascii.live` animation.

## Run without saving a script file

Open PowerShell and paste:

```powershell
iex (irm https://raw.githubusercontent.com/boncjr/HackerThing/main/HackerThing.ps1)
```

PowerShell fetches the script into memory and evaluates it. The script creates no files. Windows may still use normal memory, cache, or paging while it runs. The live animation streams from `ascii.live` and needs internet access. Close either demo window to exit.
