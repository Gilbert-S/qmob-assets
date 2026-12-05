# CUE4Parse.CLI from https://github.com/joric/CUE4Parse.CLI
# CUE4Parse.CLI is licensed under the Apache License 2.0.

$settings = @{
  CUE4ParseVersionTag = 'cli-0.2.0'
  OverwriteExisting   = $false
}

$scriptRoot = $PSScriptRoot
$binaryPath = Join-Path $scriptRoot 'cue4parse-cli\CUE4Parse.exe'
$archivePath = Join-Path $scriptRoot 'artifacts\cue4parse.zip'
$destinationPath = Join-Path $scriptRoot 'cue4parse-cli'
$downloadUrl = "https://github.com/joric/CUE4Parse.CLI/releases/download/$($settings.CUE4ParseVersionTag)/CUE4Parse.$($settings.CUE4ParseVersionTag)-Win64-bin.zip"

function Wait-ForExit {
  Write-Host ''
  Write-Host 'Press any key to exit ...'
  $host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown') | Out-Null
  exit
}

if ((Test-Path -Path $binaryPath) -and -not $settings.OverwriteExisting) {
  Write-Host 'CUE4Parse CLI binary already exists. Skipping download.' -ForegroundColor Green
  Write-Host 'Set OverwriteExisting to $true or delete the existing binary to download it.' -ForegroundColor Gray
  Wait-ForExit
}

Write-Host "Downloading CUE4Parse CLI ($($settings.CUE4ParseVersionTag))..." -ForegroundColor Blue
curl.exe --create-dirs --output $archivePath --progress-bar --location $downloadUrl

if ($LASTEXITCODE -ne 0) {
  Write-Error 'Download failed. Aborting.'
  Wait-ForExit
}

Expand-Archive -Path $archivePath -DestinationPath $destinationPath -Force
Write-Host 'CUE4Parse CLI downloaded and extracted.' -ForegroundColor Green
Remove-Item -Path $archivePath -Force
Wait-ForExit