# ECE 520/L Final Presentation

**FPGA-Assisted Room Mapping and Path Planning**  
Hamza Sulehria · Zybo Z7-10 and RPLIDAR C1 · Dec. 7, 2026

## Seven-minute talk

| Time | Slide | What to show |
| --- | --- | --- |
| 0:00–0:40 | Project overview | Show the C1 and the room-map preview. Explain why you chose to turn a room scan into a map and a forward obstacle warning. Name the data source shown on screen. |
| 0:40–1:25 | System architecture | Use `architecture.png` to trace a point from the C1 to the laptop, the ARM, the AXI GPIO interface and the custom VHDL. Show `lidar_system.bd` if available. Identify the Zynq PS, the AXI Interconnect, the two AXI GPIO blocks and Processor System Reset. |
| 1:25–2:45 | Hardware design | Walk one sample through the FIFO, Q14 lookup and signed multiplications. Show how the sector minima feed the registers for steering direction and reason at scan completion. Include the implemented utilization and timing reports when available. |
| 2:45–3:35 | Software design | Show `process_scan` in `main.c`. Explain how the ARM checks the packet, drains results and takes a snapshot of the guidance word at `END_FRAME`. Show Python using the reply to draw the map and label the decision. |
| 3:35–4:10 | Interfaces and peripherals | Trace the 32-bit command, tag and status over the AXI GPIO registers. Explain that the laptop decodes the C1's USB-serial stream and the ARM talks to the FPGA through the registers. Identify any physical connections you still need to test. |
| 4:10–4:55 | Verification and testing | Show the actual testbench transcript. Point out the 360-angle check, FIFO saturation, abort recovery and the 149 mm versus 150 mm turn boundary. |
| 4:55–6:35 | Demonstration | Use the waveform walkthrough below. On a physical Zybo run from the new build, use `self-test --guidance` to verify the eight decision and reason pairs. Show the **FPGA guidance** panel beside the map with live, replayed or synthetic input. |
| 6:35–7:00 | Conclusion | Summarize the behavior you verified. Explain one lesson from your design or tests, such as why the FPGA needs a command tag when AXI GPIO holds its last write. |

## Waveform walkthrough

Run `vivado -mode batch -source run_rtl_sim.tcl` in the project folder. Open the printed `simulation.log` and `lidar_accel_tb.wdb` paths. A successful run reaches the final `PASS` line. Use the timestamp on **FIFO full waveform marker** to find the stall quickly.

1. Show bit 31 changing in `command_word` and then echoed in `status_word`. The testbench drives the same command bits that the ARM writes through AXI GPIO. Its tag test holds a push for eight clocks, then resends the identical payload with a new tag. Two results are expected.
2. Show `dut/input_used` and `dut/output_used` reaching 16. With a result waiting and the output FIFO full, `dut/advance` goes low. Watch it resume as the testbench pops results. The log confirms 35 results were returned in order and reports the number of stalled clock cycles.
3. Show `obstacle_led` asserted after the near scan ends and cleared after the far scan ends. Explain that LD0 commits the front-sector result at the end of a drained scan.
4. At the **Steering guidance waveform marker**, show `guidance_leds` retaining `010` when the right side is 149 mm clearer, then switching to `100` at 150 mm. Show reason `01` while the FPGA holds the turn and `10` when the front reading is missing. Bits 4:2 of `status_word` carry the direction and bits 7:6 carry the reason.

## What to collect before Monday

| Evidence | Where to get it |
| --- | --- |
| Vivado block design | Open `lidar_system.bd`. Zoom so that the Zynq PS, AXI interconnect, AXI GPIO blocks, and `lidar_accel_0` are legible. |
| VHDL waveform and result | Save the standalone simulation log and capture the stall and recovery in the waveform viewer. |
| LUTs, FFs, BRAM and DSPs | Use `build/utilization.rpt` after implementation. Read Slice LUTs, Slice Registers, Block RAM Tile and DSPs from that run. Mark the counts pending if Vivado has yet to implement the design. |
| Main clock, WNS and TNS | Use `build/timing.rpt`. The design requests 100 MHz. Show the actual period, WNS, TNS, and timing coverage from the report. The simulation uses a 10 ns clock period as stimulus. |
| Board verification, if available | Run `py lidar_demo.py self-test --zybo COM4 --guidance` with the correct port. Save the console results and observe the matching LEDs. |
| Demo | Rehearse the waveform explanation. If running the board and C1, record the dashboard and the physical board together. Keep a real C1 CSV ready for replay. |

If live acquisition is unreliable, replay your saved C1 CSV through the Zybo. If a real capture is unavailable, the labeled synthetic fixtures still exercise the physical board. For the presentation, label the RTL waveform, Python preview and any board run according to what you actually ran. A recorded demonstration goes on YouTube with its link in the presentation and README.

## Explain the implementation in your own words

**Why use the FPGA?** It performs two signed multiplications in parallel, holds upstream and downstream samples in FIFOs, and tracks the four directions as results are committed. That gives the datapath a defined clocked schedule. The observed whole-system rate also depends on serial I/O and plotting.

**How does a 90° sample become a point?** A 1000 mm sample at 90° looks up cosine 0 and sine 16,384. The two multipliers generate 0 and 16,384,000. Right shift by 14 to return 0 mm X and 1000 mm Y in the C1 coordinate system. The host flips the sensor Y sign for its map frame.

**What happens when the output FIFO fills?** If the final stage has a result and the FIFO accepts no more entries, all three pipeline stages hold. The input FIFO keeps accepting commands while it has room. When draining creates room, the held result is written exactly once and the pipeline advances. The testbench reaches 35 in-flight samples under consecutive-cycle stimulus, then verifies the returned order and the stall counter.

**Why toggle a command bit?** AXI GPIO holds its last value. The tag tells the VHDL when a new command is present, including a repetition of the same payload. Echoing that tag in status lets the PS know when it can read the result or send the next command.

**How does the board decide there is an obstacle?** For every valid point the PL updates its sector minimum. After the last result is drained, the end-scan command commits LD0 if the front minimum is at or below the configured threshold. The other three minima are available as telemetry.

**How does the board select a turn?** A valid clear front return selects forward. With a close front return, the steering register selects a side whose nearest return is beyond the threshold. With both sides clear, the register keeps its previous turn until the other side is at least 150 mm clearer. An unknown front or two unavailable sides selects stop. Point to LD1 for forward, LD2 for left and LD3 for right.

**How does the decision reach the map?** The FPGA registers the direction and reason when the scan ends. The ARM copies those bits from the command acknowledgement into the serial reply. The request flag makes this telemetry optional, so both the original and extended replies have the same size. The laptop decodes the fields and displays the reason beside the map.

**Where does mapping happen?** Python transforms the FPGA's XY points into the map. It marks cells along each ray as free and the endpoint as occupied. A* uses observed free cells and an obstacle clearance margin. Additional captures use a measured sensor pose.

**What did you verify?** Point-by-point comparison checks signed coordinates and flags. Sector statistics are recomputed independently on the host. RTL stress tests exercise throughput and backpressure. Use the test outputs and actual reports from your build when describing the results.

## Course deadlines

| Date | Deliverable |
| --- | --- |
| **Mon., Dec. 7** | Mandatory 6–8 minute presentation. The instructor confirmed HDL and simulation results are fine to show while components are missing. First group meets 5:30–6:45 PM in JD 1555. Second group meets 7:00–9:30 PM in JD 1607. |
| **Mon., Dec. 14** | Final project demo session and hardware return from 6:00–9:00 PM in JD 1607. Confirm the final project demo is marked complete. |
| **Fri., Dec. 18, 11:59 PM** | Submit your public GitHub repository URL in Canvas. Include the Vivado and Vitis project files, the hardware run instructions in the README, and the demo video link. |
