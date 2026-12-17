# Uploads this project folder to https://github.com/HAMZA07-1/ECE520-LiDAR-Room-Mapping
# Double-click PUSH_TO_GITHUB.bat. A GitHub sign-in window may appear the first time.
$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root
New-Item -ItemType Directory -Force -Path (Join-Path $root 'dist') | Out-Null
Start-Transcript -Path (Join-Path $root 'dist\push_log.txt') -Force | Out-Null
$git = 'C:\Program Files\Git\cmd\git.exe'
if (-not (Test-Path $git)) { $git = 'git' }
$url = 'https://github.com/HAMZA07-1/ECE520-LiDAR-Room-Mapping.git'

if (-not (Test-Path (Join-Path $root '.git'))) { & $git init -b main }
& $git config core.longpaths true
& $git config core.autocrlf false
if (-not (& $git config user.name))  { & $git config user.name 'Hamza Sulehria' }
if (-not (& $git config user.email)) { & $git config user.email 'HAMZA07-1@users.noreply.github.com' }

& $git remote remove origin 2>$null
& $git remote add origin $url

Write-Host "`n== Adding files =="
& $git add -A
$count = (& $git diff --cached --name-only | Measure-Object -Line).Lines
Write-Host "$count files staged"
& $git commit -q -m "ECE 520 final project: FPGA-assisted LiDAR room mapping on Zybo Z7-10"
& $git branch -M main

Write-Host "`n== Uploading to GitHub (sign in if a window appears) =="
& $git push -u origin main
if ($LASTEXITCODE -eq 0) {
  Write-Host "`nPUSH OK: https://github.com/HAMZA07-1/ECE520-LiDAR-Room-Mapping"
} else {
  Write-Host "`nPUSH FAILED (exit $LASTEXITCODE) - see messages above"
}
& $git log --oneline -1
& $git ls-files | Measure-Object -Line | ForEach-Object { Write-Host "Files in repo: $($_.Lines)" }
Stop-Transcript | Out-Null
