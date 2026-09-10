# requires ImageMagick to be installed
# example: winget install ImageMagick.ImageMagick

$Pak = "C:\Program Files (x86)\Steam\steamapps\common\Foxhole\War\Content\Paks\War-WindowsNoEditor.pak"
$Parser = "cue4parse-cli\cue4parse.exe"
$OutputDir = "assets\map-icons\"

# Tint colors
$WardenTint = "#5b96c9"
$ColonialTint  = "#75a368"






if ( !(Test-Path -Path $Parser) )
{
  Write-Host "CUE4Parse CLI binary not found at path $Parser. Aborting." -ForegroundColor Red
  exit 1
}



if ((Test-Path -Path $OutputDir)) {
  Write-Host "Cleaned up existing Icons at $OutputDir." -ForegroundColor Yellow
  Remove-Item -Path $OutputDir -Recurse -Force
}

if ((Test-Path -Path "artifacts/War")) {
  Write-Host "Cleaned up existing artifacts." -ForegroundColor Yellow
  Remove-Item -Path "artifacts/War" -Recurse -Force
}



Write-Host "Extracting Item Icons from PAK..." -ForegroundColor Blue
& $Parser --pak $($Pak) -g GAME_UE4_24 -f "png" `
  -o "artifacts/"  `
  -p "War/Content/Textures/UI/MapIcons/*MapIcon*" `
  -p "War/Content/Textures/UI/MapIcons/Shipyard.uasset"



Write-Host "Moving extracted icons to $OutputDir ..." -ForegroundColor Blue
if (!(Test-Path -Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir | Out-Null
}
Move-Item -Path "artifacts/War/Content/Textures/UI/MapIcons/*" -Destination $OutputDir -Force






Write-Host "Creating warden and colonial tinted icon variants ..." -ForegroundColor Blue
# Get images - filter out the ones ending with capitzal W or C
$Images = Get-ChildItem $OutputDir -File | Where-Object { $_.BaseName -notmatch '[WC]$' }

foreach ($Image in $Images)
{
    $Directory = $Image.DirectoryName
    $BaseName  = $Image.BaseName
    $Extension = $Image.Extension

    $WardenOutput = Join-Path $Directory "${BaseName}W${Extension}"
    $ColonialOutput  = Join-Path $Directory "${BaseName}C${Extension}"

    

    Write-Host "tinting: $($Image.Name)"

    # Warden tint
    & magick $Image.FullName `
        -channel RGB +level 15%,100% +channel `
        '(' +clone -alpha extract -write mpr:originalAlpha +delete ')' `
        '(' +clone -alpha off -fill $WardenTint -colorize 100% ')' `
        -compose Multiply -composite `
        mpr:originalAlpha -alpha off `
        -compose CopyOpacity -composite `
        $WardenOutput

    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Failed to warden tint: $($Image.Name)"
        continue
    }
    


    # Colonial tint
    & magick $Image.FullName `
    -channel RGB +level 15%,100% +channel `
        '(' +clone -alpha extract -write mpr:originalAlpha +delete ')' `
        '(' +clone -alpha off -fill $ColonialTint -colorize 100% ')' `
        -compose Multiply -composite `
        mpr:originalAlpha -alpha off `
        -compose CopyOpacity -composite `
        $ColonialOutput

    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Failed to colonial tint: $($Image.Name)"
        continue
    }
}

Write-Host ""
Write-Host "Done." -ForegroundColor Green