@echo off
rem Double-click to open the live LiDAR map through the Zybo (run RUN_CHECK.bat first after a power cycle).
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$p = Get-CimInstance Win32_PnPEntity | Where-Object { $_.Name -match '\((COM\d+)\)' };" ^
  "$z = ($p | Where-Object Name -like 'USB Serial Port*' | Select-Object -First 1).Name -replace '.*\((COM\d+)\).*','$1';" ^
  "$l = ($p | Where-Object Name -like '*CP210*' | Select-Object -First 1).Name -replace '.*\((COM\d+)\).*','$1';" ^
  "Write-Host \"Zybo $z  LiDAR $l\"; py .\lidar_demo.py show --lidar $l --zybo $z"
pause
