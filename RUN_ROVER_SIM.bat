@echo off
rem Runs the drive_control testbench in Vivado XSim. Log: build_rover\rover_sim_console.log
cd /d "%~dp0"
if not exist build_rover mkdir build_rover
call "C:\Xilinx\Vivado\2023.1\bin\vivado.bat" -mode batch -nojournal -nolog -source run_rover_sim.tcl > build_rover\rover_sim_console.log 2>&1
type build_rover\rover_sim_console.log | findstr /C:"Note:" /C:"PASS" /C:"passed" /C:"Failure" /C:"ERROR"
echo DONE
pause
