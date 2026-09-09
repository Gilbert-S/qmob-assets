# build map tiles for leaflet.js from Foxhole map hex images extracted from game file paks

Param(
    [string] $Mod = "default",
    [string] $Pak = "C:\Program Files (x86)\Steam\steamapps\common\Foxhole\War\Content\Paks\War-WindowsNoEditor.pak",
    [string] $Res = "1k"
)

$Parser = "cue4parse-cli/cue4parse.exe"
$OutputDir = "assets/map-tiles/$($Mod)/"

$Zoom = if ($Res -eq "2k") { 6 } else { 5 }




if ( !(Test-Path -Path $Parser) )
{
  Write-Host "CUE4Parse CLI binary not found at path $Parser. Aborting." -ForegroundColor Red
  exit 1
}



# if (Test-Path -Path "artifacts/War")
# {
#   Write-Host "Cleaning up existing artifacts ..." -ForegroundColor Yellow
#   Remove-Item -Path "artifacts/War" -Recurse -Force
# }

# Write-Host "Extracting map hex images from pak ..." -ForegroundColor Blue
# & $Parser --pak $($Pak) -g GAME_UE4_24 -f "png" --compression oodle -v `
#   -o "artifacts/"  `
#   -p "War/Content/Textures/UI/HexMaps/Processed/*"

# if ($LASTEXITCODE -ne 0) {
#   Write-Host "Failed to extract map hex images from pak." -ForegroundColor Red
#   exit 1
# }





Write-Host "Stitching map hex images to one big map ..." -ForegroundColor Blue
dotnet run --project map-stitcher map-stitcher/map$($Res).xml artifacts/map.png

if ($LASTEXITCODE -ne 0) {
  Write-Host "Failed to stitch map hex images to one big map." -ForegroundColor Red
  exit 1
}




if (Test-Path -Path $OutputDir) {
  Write-Host "Cleaning up existing map tiles at $OutputDir ..." -ForegroundColor Yellow
  Remove-Item -Path $OutputDir -Recurse -Force
}

Write-Host "Generating map tiles from stitched map ..." -ForegroundColor Blue
dotnet run --project tiler -input "artifacts\map.png" -zoom $Zoom -filename "$($OutputDir){z}/{x}/{y}.webp"

if ($LASTEXITCODE -ne 0) {
  Write-Host "Failed to generate map tiles from stitched map." -ForegroundColor Red
  exit 1
}



Write-Host "Done." -ForegroundColor Green