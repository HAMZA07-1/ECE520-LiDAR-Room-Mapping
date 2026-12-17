# One-click health check for the ECE 520 LiDAR demo.
# Finds the COM ports, loads the Zybo, runs the board self-test and a short live
# C1 capture through the FPGA. Everything is logged to build\demo_check.log.
$ErrorActionPreference = 'Continue'
Set-Location -LiteralPath $PSScriptRoot
$log = Join-Path $PSScriptRoot 'build\demo_check.log'
"ECE 520 demo check  $(Get-Date)" | Out-File -FilePath $log -Encoding utf8
$results = [ordered]@{}

function Step($name) {
    $line = "`r`n==== $name ===="
    Write-Host $line -ForegroundColor Cyan
    $line | Out-File -FilePath $log -Append -Encoding utf8
}
function Run($label, [scriptblock]$command) {
    & $command 2>&1 | ForEach-Object { "$_" } | Tee-Object -FilePath $log -Append | Write-Host
    $code = $LASTEXITCODE
    $results[$label] = if ($code -eq 0) { 'PASS' } else { "FAIL (exit $code)" }
    "-> $label : $($results[$label])" | Tee-Object -FilePath $log -Append | Write-Host
    return ($code -eq 0)
}

Step 'Serial ports'
$ports = Get-CimInstance Win32_PnPEntity | Where-Object { $_.Name -match '\((COM\d+)\)' }
$ports | ForEach-Object { $_.Name } | Tee-Object -FilePath $log -Append | Write-Host
$zybo = ($ports | Where-Object Name -like 'USB Serial Port*' | Select-Object -First 1)
$lidar = ($ports | Where-Object Name -like '*CP210*' | Select-Object -First 1)
$zyboPort = if ($zybo -and $zybo.Name -match '\((COM\d+)\)') { $Matches[1] } else { $null }
$lidarPort = if ($lidar -and $lidar.Name -match '\((COM\d+)\)') { $Matches[1] } else { $null }
"Zybo port: $zyboPort   LiDAR port: $lidarPort" | Tee-Object -FilePath $log -Append | Write-Host
$results['Zybo port found'] = if ($zyboPort) { "PASS ($zyboPort)" } else { 'FAIL' }
$results['LiDAR port found'] = if ($lidarPort) { "PASS ($lidarPort)" } else { 'FAIL' }

Step 'Back up the known-good ARM program'
$elf = Get-ChildItem .\build\vitis\lidar_app -Recurse -Filter lidar_app.elf -File -ErrorAction SilentlyContinue | Select-Object -First 1
$backup = '.\build\known_good'
if ($elf -and -not (Test-Path "$backup\lidar_app.elf")) {
    New-Item -ItemType Directory -Force -Path $backup | Out-Null
    Copy-Item $elf.FullName "$backup\lidar_app.elf"
    "Saved $($elf.FullName) to $backup" | Tee-Object -FilePath $log -Append | Write-Host
} else {
    "Backup already present or no ELF found." | Tee-Object -FilePath $log -Append | Write-Host
}

Step 'Python unit tests'
Run 'Python unit tests' { py -m unittest -q test_lidar } | Out-Null

if ($zyboPort) {
    Step 'Program the Zybo (bitstream + ARM app)'
    $loaded = Run 'Zybo programmed' { & 'C:\Xilinx\Vitis\2023.1\bin\xsct.bat' .\finish_zybo.tcl }
    if ($loaded) {
        Start-Sleep -Seconds 2
        Step 'Board self-test'
        Run 'Board self-test (12 cases)' { py .\lidar_demo.py self-test --zybo $zyboPort --guidance } | Out-Null
        if ($lidarPort) {
            Step 'Live C1 -> Zybo check (20 scans, saves build\live_check.png)'
            $env:MPLBACKEND = 'Agg'
            Run 'Live C1 through FPGA' {
                py .\lidar_demo.py show --lidar $lidarPort --zybo $zyboPort --frames 20 --save .\build\live_check.png
            } | Out-Null
            Remove-Item Env:MPLBACKEND
        }
    }
}

Step 'Summary'
$results.GetEnumerator() | ForEach-Object { "{0,-30} {1}" -f $_.Key, $_.Value } |
    Tee-Object -FilePath $log -Append | Write-Host
"DONE" | Tee-Object -FilePath $log -Append | Write-Host
