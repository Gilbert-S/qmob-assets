# extracts item icons from Foxhole game pak files

Param(
    [string] $Mod = "default",
    [string] $Pak = "C:\Program Files (x86)\Steam\steamapps\common\Foxhole\War\Content\Paks\War-WindowsNoEditor.pak",
    [boolean] $CleanOutput = $true
)

$Parser = "cue4parse-cli\cue4parse.exe"
$OutputDir = "assets\item-icons\$($Mod)\"





if ( !(Test-Path -Path $Parser) )
{
  Write-Host "CUE4Parse CLI binary not found at path $Parser. Aborting." -ForegroundColor Red
  exit 1
}



if ((Test-Path -Path $OutputDir) -and $CleanOutput) {
  Write-Host "Cleaned up existing Icons at $OutputDir." -ForegroundColor Yellow
  Remove-Item -Path $OutputDir -Recurse -Force
}



Write-Host "Extracting Item Icons from PAK..." -ForegroundColor Blue
& $Parser --pak $($Pak) -g GAME_UE4_24 -f "png" `
  -o $OutputDir  `
  -p "War/Content/Slate/Images/ResourceFuelIcon.uasset" `
  -p "War/Content/Textures/UI/ATLargeAmmoIcon.uasset" `
  -p "War/Content/Textures/UI/ItemIcons/*" `
  -p "War/Content/Textures/UI/Menus/BangaloreItemIcon.uasset" `
  -p "War/Content/Textures/UI/StructureIcons/EngineRoomPipeIcon.uasset" `
  -p "War/Content/Textures/UI/StructureIcons/SatchelCharge.uasset" `
  -p "War/Content/Textures/UI/VehicleIcons/AAAmmoIcon.uasset" `
  -p "War/Content/Textures/UI/VehicleIcons/AerialBombsIcon.uasset" `
  -p "War/Content/Textures/UI/VehicleIcons/AircraftAmmoIcon.uasset" `
  -p "War/Content/Textures/UI/VehicleIcons/DiveBomberAmmoIcon.uasset" `
  -p "War/Content/Textures/UI/VehicleIcons/LightAAAmmoIcon.uasset" `
  -p "War/Content/Textures/UI/StructureIcons/FuelTankIcon.uasset" `
  -p "War/Content/Textures/UI/VehicleIcons/OilTankerWarIcon.uasset" `
  -p "War/Content/Slate/Images/ResourceClothIcon.uasset" `
  -p "War/Content/Textures/UI/VehicleIcons/MiniDepthChargeAmmoIcon.uasset"
  



Write-Host ""
Write-Host "Done." -ForegroundColor Green
exit