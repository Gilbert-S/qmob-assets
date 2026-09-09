# Foxhole map mod WG.IX
# https://www.nexusmods.com/foxhole/mods/135

Write-Host "Wolfgang WG.IX 01A" -ForegroundColor Magenta
. .\build_map_tiles.ps1 -Res "2k" -Mod "WG-IX-01A" `
  -Pak "C:\Temp\Foxhole\War-WindowsNoEditor_Map_01A_Style01_Clean_WG_Ver.3.1.pak"

Write-Host "Wolfgang WG.IX 02A" -ForegroundColor Magenta
. .\build_map_tiles.ps1 -Res "2k" -Mod "WG-IX-02A" `
  -Pak "C:\Temp\Foxhole\War-WindowsNoEditor_Map_02A_Style01Dark_Clean_WG_Ver.3.1.pak"