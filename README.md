# FPGA-Assisted LiDAR Room Mapping (Zybo Z7-10)

ECE 520/L System-on-Chip Design, CSUN, Fall 2026  
Hamza Sulehria  
Instructor: Prof. Aaron Nanas

Demo video: [add YouTube link]

## Overview

For this project I connected an RPLIDAR C1 to a Zybo Z7-10 and moved the per-point math into custom VHDL on the programmable logic. The laptop reads the C1 over USB, sends each scan to the Zybo over UART, and the ARM core passes the points to my hardware through AXI GPIO. The PL converts every (angle, distance) pair to X/Y in millimeters, keeps the closest return in four sectors (front, right, rear, left), turns on LD0 if something is within 700 mm in front, and picks a direction (forward, left, right or stop) that it shows on LD1 to LD3. The results go back to the laptop, where a Python script draws the map.

The Python side also computes the same coordinates in software and compares them to what the FPGA sent back. If anything doesn't match, the program stops with an error. I used this the whole time while debugging, and the final runs matched on every scan.

![Live dashboard](docs/live_dashboard.png)

This screenshot is from a live run. The LiDAR was sitting in a box with things about 10 cm away on every side, so the FPGA reported an obstacle in front, LD0 was on, and the decision was Stop.

## System diagram

![Architecture](docs/architecture.png)

The work is split like this:

- PL (VHDL): range/angle checks, sine/cosine lookup, X/Y multiply, sector minimums, LD0, steering decision
- PS (C on the Cortex-A9, bare-metal): UART packets with CRC, sending points to the PL in batches of 16, reading results and status back
- Laptop (Python): reading the C1, drawing the map, checking the FPGA results

I kept the C1 decoding on the laptop because it let me test the sensor and the Zybo separately. When something broke I could tell which side it was on.

## Vivado block design

![Block design](docs/block_design.png)

The block design is the Zynq PS, a reset block, an AXI interconnect, two AXI GPIOs and my module (`lidar_accel`, added as a module reference). The PL clock is FCLK_CLK0 at 100 MHz.

- `scan_io` at 0x41200000: channel 1 is the command word from the ARM, channel 2 is the X/Y result (or a statistic) back to the ARM
- `scan_status` at 0x41210000: handshake bit, FIFO flags and the guidance bits

## Hardware design

The pipeline in `lidar_accel.vhd` has an input FIFO (16 entries), three stages and an output FIFO (16 entries):

1. Stage 0 checks that the range is between 100 and 12,000 mm and the angle is 0 to 359, and works out which sector the point is in.
2. Stage 1 looks up cos and sin from a 360-entry ROM (`trig_rom_pkg.vhd`). The values are scaled by 2^14 (Q14).
3. Stage 2 multiplies the range by cos and sin at the same time (this uses 2 DSP slices) and shifts right by 14 to get millimeters.

For example, 1000 mm at 90 degrees gives cos = 0 and sin = 16384, so X = 0 and Y = 1000.

If the output FIFO fills up, all the stages stall together, so no points get dropped or mixed up. The testbench checks this case on purpose.

Sectors in degrees: front is 330 to 30, right is 31 to 120, rear is 121 to 239, left is 240 to 329.

`lidar_guidance.vhd` makes the steering decision at the end of each scan:

- Front clear: Forward (LD1)
- Front blocked: turn toward the clear side, Left (LD2) or Right (LD3)
- Front blocked and both sides blocked, or no valid front reading: Stop (all off)

When both sides are clear, the current turn stays until the other side has at least 150 mm more room. Without this the decision kept flipping back and forth between scans. The tests check both 149 mm (holds) and 150 mm (switches).

### Utilization and timing

From `build/utilization.rpt` and `build/timing.rpt` after implementation:

| Resource | Used | Available | % |
|---|---:|---:|---:|
| LUT | 1380 | 17600 | 7.84 |
| FF | 1709 | 35200 | 4.86 |
| DSP | 2 | 80 | 2.50 |
| BRAM | 0 | 60 | 0 |

Timing at 100 MHz is met. WNS is +2.550 ns, TNS is 0, hold slack is +0.033 ns, and none of the 4070 endpoints fail.

## Software (ARM)

`main.c` is a Vitis 2023.1 standalone application. The loop is:

1. Wait for a packet starting with `C1 42` from the laptop and check its CRC-16.
2. Send BEGIN, then push points and pop results 16 at a time.
3. Send END and read the statistics (valid/rejected counts, sector minimums, cycle counts, FIFO peaks).
4. Send back a packet starting with `C1 56` with the results, the statistics and how long the ARM+PL work took in microseconds.

The command word is bit 31 = toggle bit, bits 30:28 = opcode (0 push, 1 begin, 2 pop, 3 end, 4 read stat, 5 abort), and for a push the angle goes in bits 24:16 and the range in bits 15:0.

The toggle bit is there because an AXI GPIO output just holds its value. If the ARM sent the same command twice, the hardware wouldn't see a change. So the ARM flips bit 31 every time and waits until the PL echoes it back in the status register before sending the next command.

For a scan of about 180 points, the ARM+PL time was around 536 µs. Most of the delay in the live demo is the 115200-baud UART, not the FPGA.

## Testing

I tested in three steps.

Step 1: RTL simulation in Vivado XSim (`lidar_accel_tb.vhd`, run with `run_rtl_sim.tcl`). It checks all 360 angles, the range limits, sector minimums, LD0, a full-FIFO stall, abort, the toggle handshake and the steering cases. The log ends with:

```
PASS: coordinate pipeline, FIFO, command handshake and steering guidance
```

Step 2: Self-test on the real board (`py lidar_demo.py self-test --zybo COM4 --guidance`). The laptop sends known inputs and checks the answers. All 12 cases passed. This is from `build/demo_check.log`:

```
PASS | Limits, sectors and rejected points | 17 results | PS + PL 60 us
PASS | All 360 ROM angles, 23 batches | 360 results | PS + PL 1052 us
PASS | Threshold equality | 2 results | PS + PL 15 us
PASS | One millimeter below the front return | 2 results | PS + PL 15 us
PASS | Clear front | Forward | Based on sector clearance | LD1
PASS | Initial tie | Left | Based on sector clearance | LD2
PASS | Right gains 149 mm | Left | Held by 150 mm turn margin | LD2
PASS | Right gains 150 mm | Right | Based on sector clearance | LD3
PASS | Left gains 149 mm | Right | Held by 150 mm turn margin | LD3
PASS | Left gains 150 mm | Left | Based on sector clearance | LD2
PASS | Blocked sides | Stop | No clear direction | LD1-LD3 off
PASS | Unknown front | Stop | No valid front return | LD1-LD3 off
```

Step 3: Live run with the C1. The laptop compares every FPGA result to its own calculation on each scan.

The Python unit tests are in `test_lidar.py` (`py -m unittest -v test_lidar.py`).

## How to run

You need Vivado and Vitis 2023.1, Python 3.10 or newer, the Digilent board files for the Zybo Z7-10, and the Silicon Labs CP210x driver for the C1's USB adapter. On the Zybo, set JP5 to JTAG and JP6 to USB.

```
py -m pip install -r requirements.txt
```

The easiest way is to double-click `RUN_CHECK.bat`. It finds the two COM ports, programs the Zybo, runs the tests and does a short live check. Then double-click `LIVE_DEMO.bat` to open the map. The bitstream is lost when the board is powered off, so run `RUN_CHECK.bat` again after a power cycle.

To do it by hand from the project folder:

```
# simulation (no board needed)
C:\Xilinx\Vivado\2023.1\bin\vivado.bat -mode batch -source run_rtl_sim.tcl

# build the hardware (project, bitstream, XSA, reports)
C:\Xilinx\Vivado\2023.1\bin\vivado.bat -mode batch -source build_hw.tcl

# build the ARM app, then program the board and start it
C:\Xilinx\Vitis\2023.1\bin\xsct.bat build_sw.tcl
C:\Xilinx\Vitis\2023.1\bin\xsct.bat finish_zybo.tcl

# find the ports, then test and run
py lidar_demo.py ports
py lidar_demo.py self-test --zybo COM4 --guidance
py lidar_demo.py show --lidar COM5 --zybo COM4
```

On my laptop the Zybo was COM4 and the C1 was COM5. Yours may be different.

Without the sensor you can still run `py lidar_demo.py show --synthetic --zybo COM4` (a fake room sent through the board) or `py lidar_demo.py show --synthetic --reference` (no hardware at all).

In the map window, B saves a baseline for change detection, clicking two free cells draws an A* path, R clears it and q closes the window.

## Motor drive (simulation only)

The plan was to put this on a small rover. The chassis parts came late and I couldn't get it wired in time, so after talking to the professor I finished the motor side in VHDL and tested it in simulation only.

`drive_control.vhd` is for a Cytron MDD10A driver. It does:

- 16 kHz PWM with direction for each wheel
- speed ramping, and it only reverses a wheel after it has slowed to zero
- a 0.6 s watchdog that stops the motors if the laptop stops sending updates
- an auto mode that drives from the FPGA's own steering decision
- quadrature decoding for two wheel encoders

The XSim testbench (`drive_control_tb.vhd`, `run_rover_sim.tcl`) passes. The build scripts, pin file (`zybo_rover.xdc`) and wiring notes (`ROVER_BUILD.md`) are in the repo, but this part has not been run on hardware.

## Problems I ran into

- The C1 adapter didn't show up as a COM port at first. Device Manager showed Code 28 until I installed the CP210x driver.
- If every direction reads about 0.1 m, the C1 is boxed in (laptop lid, cables, its box). It needs open space around it.
- "could not open port" means another program (like the Vitis serial terminal) already has it open.
- If the Zybo doesn't reply, it usually lost its bitstream after a power cycle. Run `RUN_CHECK.bat` or `finish_zybo.tcl` again.

## Files

- `lidar_accel.vhd`: the pipeline, handshake, counters, sector minimums, LD0
- `lidar_guidance.vhd`: steering decision
- `lidar_fifo.vhd`: FIFO
- `trig_rom_pkg.vhd`: sin/cos table
- `lidar_accel_tb.vhd`, `run_rtl_sim.tcl`: testbench and sim script
- `zybo_z7_10.xdc`: LED pins (LD0 M14, LD1 M15, LD2 G14, LD3 D18)
- `build_hw.tcl`: creates the Vivado project and block design and builds it
- `main.c`, `build_sw.tcl`, `finish_zybo.tcl`: ARM code, Vitis build, board loader
- `lidar_serial.py`, `lidar_mapping.py`, `lidar_demo.py`: Python side
- `test_lidar.py`, `tests/`: tests
- `RUN_CHECK.bat`, `demo_check.ps1`, `LIVE_DEMO.bat`: one-click scripts
- `drive_control*.vhd`, `build_rover.tcl`, `finish_rover.tcl`, `zybo_rover.xdc`, `run_rover_sim.tcl`, `ROVER_BUILD.md`: motor drive
- `build/vivado/`: Vivado project (`lidar_advanced.xpr`)
- `build/vitis/`: Vitis workspace
- `build/`: bitstream, XSA, reports, sim logs

## References

- Digilent, Zybo Z7 Reference Manual
- AMD, Zynq-7000 SoC Technical Reference Manual (UG585)
- AMD, AXI GPIO Product Guide (PG144)
- Slamtec, RPLIDAR C1 datasheet and communication protocol
- Cytron, MDD10A user manual
