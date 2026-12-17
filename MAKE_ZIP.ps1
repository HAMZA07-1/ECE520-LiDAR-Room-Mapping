# Packs the whole project (sources, scripts, docs, Vivado + Vitis projects, reports, logs)
# into dist\ECE520_LiDAR_Final_Project.zip. Double-click MAKE_ZIP.bat to run.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$parent = Split-Path -Parent $root
$name = Split-Path -Leaf $root
$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force -Path $dist | Out-Null
$zip = Join-Path $dist 'ECE520_LiDAR_Final_Project.zip'
if (Test-Path $zip) { Remove-Item $zip -Force }
Write-Host "Zipping $root ..."
Push-Location $parent
& tar.exe -a -c -f $zip --exclude "$name/dist" --exclude "__pycache__" --exclude ".Xil" --exclude "*.pyc" $name 2>&1 | Out-String | Write-Host
Pop-Location
$log = Join-Path $dist 'zip_contents.txt'
& tar.exe -t -f $zip > $log
$n = (Get-Content $log | Measure-Object -Line).Lines
$mb = [math]::Round((Get-Item $zip).Length / 1MB, 1)
"Created $zip  ($mb MB, $n entries)" | Tee-Object -FilePath (Join-Path $dist 'zip_result.txt')
