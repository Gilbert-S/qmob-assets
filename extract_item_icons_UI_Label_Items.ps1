# extracts item icons for UI Label Icons Mod
# https://sentsu.itch.io/foxhole-ui-label-icons

. ./extract_item_icons.ps1 -Mod "UI_Label_Items" -CleanOutput $true -Pak "C:\Program Files (x86)\Steam\steamapps\common\Foxhole\War\Content\Paks\alternative_mods\UI_Label_Items\War-WindowsNoEditor_UI_Label_Items_v7.1.pak"
. ./extract_item_icons.ps1 -Mod "UI_Label_Items" -CleanOutput $false -Pak "C:\Program Files (x86)\Steam\steamapps\common\Foxhole\War\Content\Paks\alternative_mods\UI_Label_Items\War-WindowsNoEditor_UI_Label_Materials_v6.1.pak"
. ./extract_item_icons.ps1 -Mod "UI_Label_Items" -CleanOutput $false -Pak "C:\Program Files (x86)\Steam\steamapps\common\Foxhole\War\Content\Paks\alternative_mods\UI_Label_Items\War-WindowsNoEditor_UI_Label_Vehicles_v7.0.pak"