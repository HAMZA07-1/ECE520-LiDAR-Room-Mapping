# ECE 520 LiDAR Rover: Build and Bring-Up Guide

The rover drives itself from the FPGA's steering decision. The C1 scans, the laptop forwards
each scan to the Zybo, the VHDL pipeline decides Forward / Left / Right / Stop, and the new
`drive_control` block turns that decision into PWM and direction signals for the Cytron MDD10A.
Wheel encoders are counted in hardware and reported back to the laptop.

The laptop follows the rover on two USB cables (Zybo J12 and the C1 adapter). The Zybo and C1
run from USB power. The battery only powers the motors through the Cytron.

```
C1 ──USB── laptop ──USB── Zybo ARM ──AXI── lidar_accel (VHDL) ──guidance──┐
                                    └─AXI── drive_control (VHDL) ◄────────┘
                                              │ PWM/DIR (Pmod JE) → Cytron → motors
                                              └ encoders A/B (Pmod JC) ◄── wheels
```

## Safety rules

- **Wheels off the ground** for every first test after a wiring change.
- The motors can only run while the laptop keeps sending commands. If the laptop, USB cable or
  program stops for 0.6 s, the FPGA watchdog cuts both motors and stays stopped until you
  disarm and re-arm.
- The **X** key stops everything. Unplugging the battery is the hard stop. Keep the battery plug
  where you can reach it.
- Power everything **off** while wiring. Never connect the battery to any Zybo pin.

## 1. Mechanical layout (bottom to top)

1. **Chassis, motors, wheels and caster.** Use the end with the drive wheels as the front.
2. **Battery** low and centered between the drive wheels, strapped down with Velcro or zip ties.
   Weight over the drive wheels gives traction.
3. **Cytron MDD10A** next to the motors so the motor wires are short. Its terminals should face
   where you can reach them with a screwdriver.
4. **Zybo** on four standoffs over the battery area, with J12 (micro-USB) facing the **rear** so
   the tether leaves backwards. Pmod JE and JC must be reachable. Put a sheet of plastic or
   cardboard under it if any metal or wire could touch its underside.
5. **RPLIDAR C1** on the highest point, level, with nothing taller than its scan window anywhere
   around it. Its cable goes to the rear.
   - The FPGA ignores returns closer than 100 mm, so rover parts within 10 cm of the LiDAR's
     center won't show up as obstacles. Anything sticking out further, such as cables,
     will.
   - The rear sector (120° to 240°) is not used for steering, so the trailing tether is fine.
6. **Tether:** zip-tie both USB cables to the rear of the chassis with a little slack, so a tug
   pulls on the chassis instead of the connectors.
7. Leave the servo tilt bracket off for now. A tilting scanner breaks the 2D steering.

## 2. Power

| From | To | Notes |
|---|---|---|
| Battery + | (switch / fuse if you have one) → Cytron **POWER +** | Cytron accepts 5–30 V |
| Battery − | Cytron **POWER −** | |
| Laptop USB | Zybo J12 | JP5 = JTAG, JP6 = USB (board powered from USB) |
| Laptop USB | C1 adapter | as in the demo |

Battery check before connecting:
- **2S LiPo (7.4 V, 8.4 V full):** good match for the 3–12 V motors.
- **3S LiPo (11.1 V, 12.6 V full):** works, but keep duties ≤ 200 so the motors see ≤ ~10 V.
- **4× AA NiMH (4.8 V):** below the Cytron's 5 V minimum. Don't use it.
- **4× AA alkaline (6 V):** only for light bench tests; it sags under load.

The two Hobbywing UBECs are not needed while tethered. They're for a later fully onboard
version (5 V for the Zybo and C1, 5 V for a servo).

## 3. Signal wiring

### Zybo Pmod JE → Cytron control header

Pmod pin numbering: with the Zybo's Pmod connectors facing you, the top row is pins 1–6
(pin 1 is marked on the silkscreen) and the bottom row is 7–12. Pins 5/11 are GND, 6/12 are 3.3 V.

| Zybo pin | Signal | Cytron pin |
|---|---|---|
| JE1 | left PWM | **PWM1** |
| JE2 | left direction | **DIR1** |
| JE3 | right PWM | **PWM2** |
| JE4 | right direction | **DIR2** |
| JE5 | GND | **GND** (control header) |
| JE6 | 3.3 V | **leave unconnected** |

### Motors → Cytron outputs

| Motor wires | Cytron |
|---|---|
| Left motor (M+ / M−, usually red/white or labeled M1/M2) | **M1A / M1B** |
| Right motor | **M2A / M2B** |

If a wheel turns the wrong way, you don't have to rewire it. `motor-test` tells you which
`--invert-left` / `--invert-right` flag to use.

### Encoders → Zybo Pmod JC

Each encoder motor has a 6-wire cable: two motor wires, encoder VCC, encoder GND, and
outputs A and B (sometimes labeled C1/C2 or H1/H2). Check the label or listing before you
power them.

**If the encoder accepts 3.3 V** (most listings say 3.3–5 V), wire it directly:

| Encoder wire | Zybo pin |
|---|---|
| Left A | JC1 |
| Left B | JC2 |
| Right A | JC3 |
| Right B | JC4 |
| Both encoder GND | JC5 |
| Both encoder VCC | JC6 (3.3 V) |

The FPGA enables internal pull-ups on these pins, so open-collector encoders work too.

**If the encoder needs 5 V**, its outputs may swing to 5 V, which would damage the Zybo. Power
the encoders from a 5 V source (a UBEC set to 5 V, with its ground joined to the Zybo GND) and
pass A/B through the **SN74LVC245AN** powered at 3.3 V:

| 74LVC245 pin | Connect to |
|---|---|
| 20 VCC | Zybo JC6 (3.3 V) |
| 10 GND | Zybo JC5 |
| 1 DIR | 3.3 V (A side → B side) |
| 19 OE | GND |
| 2, 3, 4, 5 (A1–A4) | Left A, Left B, Right A, Right B |
| 18, 17, 16, 15 (B1–B4) | JC1, JC2, JC3, JC4 |
| 6, 7, 8, 9 (A5–A8) | GND (unused inputs must not float) |
| 100 nF capacitor (marked 104) | across pins 20 and 10, close to the chip |

Common ground: battery −, Cytron GND, Zybo GND and encoder GND must all be connected. The
Cytron's control-header GND joined to JE5 does this.

## 4. Bring-up, step by step

Run everything from PowerShell in `C:\Users\Admin\ECE520_LiDAR`.

```powershell
Set-Location -LiteralPath "$env:USERPROFILE\ECE520_LiDAR"
$vivado = 'C:\Xilinx\Vivado\2023.1\bin\vivado.bat'
$xsct   = 'C:\Xilinx\Vitis\2023.1\bin\xsct.bat'
```

**Step 1: simulate the drive controller** (about 1 minute). Look for `Drive testbench passed`.
```powershell
& $vivado -mode batch -source run_rover_sim.tcl
```

**Step 2: build the rover hardware** (about 10–20 minutes). It goes into `build_rover\`. Your demo
build in `build\` is untouched. Look for `Worst setup slack` (must be ≥ 0) and `Hardware handoff`.
```powershell
& $vivado -mode batch -source build_rover.tcl
```

**Step 3: build and load the ARM app.** Repeat after every Zybo power cycle.
```powershell
& $xsct .\finish_rover.tcl
```

**Step 4: regression check.** The LiDAR path must still pass all 12 tests.
```powershell
py .\lidar_demo.py self-test --zybo COM4 --guidance
```

**Step 5: wheels in the air, motor test.** Battery connected to the Cytron. Answer the
y/n questions by watching the wheels.
```powershell
py .\lidar_demo.py motor-test --zybo COM4
```
Fix whatever it prints under `FIX`, then run it again until it says `PASS`. It also prints the
invert flags to use below.

**Step 6: point the LiDAR forward.** Rover on the floor, battery unplugged.
```powershell
py .\lidar_demo.py show --lidar COM5 --zybo COM4
```
Hold a box 40 cm in front of the rover's nose. **Front** must drop to ~0.4 m and LD0 must
light. If Left or Right drops instead, rerun with `--yaw-offset 90`, `180` or `270` until
Front responds. Use that offset from now on.

**Step 7: manual driving.** Battery plugged in, open floor, wheels on the ground.
```powershell
py .\lidar_demo.py show --lidar COM5 --zybo COM4 --drive --yaw-offset 0
```
(Add any `--invert-left` / `--invert-right` from Step 5.) Click the map window so it has
keyboard focus, then:

| Key | Action |
|---|---|
| Space | arm / disarm |
| Hold ↑ ↓ ← → | drive (the rover stops 0.35 s after you let go) |
| A | toggle **auto**: the FPGA steers |
| X | stop and disarm |

**Step 8: autonomous mode.** Press **A**, then **Space**. The rover drives forward at
`--cruise` (default 70/255) and pivots at `--turn` (default 80) away from anything closer
than 0.70 m in its front 60° cone. Start slow (`--cruise 55`) and walk behind it with the
laptop. Change the stopping distance with `--near-mm 900`.

## 5. Troubleshooting

| Symptom | Fix |
|---|---|
| `This bitstream has no drive stage` | You loaded the demo build. Run `finish_rover.tcl`. |
| Motors twitch then stop, message `Watchdog stopped the motors` | The laptop loop paused for more than 0.6 s. Don't drag the window while driving; press Space to re-arm. |
| Wheels hum but don't turn | Duty too low for the load: raise `--cruise` / `--manual-duty` by 10. |
| Rover pivots but never goes forward in auto | Front sector sees something, often the rover's own cable or LiDAR mount. Check the map for a dot right at the scanner. |
| Encoder counts stay 0 | VCC/GND to the encoder, or A/B on the wrong JC pins. Run `motor-test`. |
| `glitches` keep rising | Noisy encoder wires: shorten them, twist each A/B with GND, keep them away from the motor wires. |
| Turns the wrong way in auto | The LiDAR is mirrored or offset. Redo Step 6. |

## 6. What's new for the report and presentation

- **drive_control.vhd:** a 16 kHz sign-magnitude PWM generator for two channels; a slew-rate
  limiter (0→full in 255 ms) that only reverses a wheel after its duty reaches zero; a
  heartbeat watchdog with a latched trip that needs an explicit disarm; an auto mode that maps
  the FPGA guidance straight to wheel commands, so the steering loop never passes through
  software; and two 4× quadrature decoders with two-flop synchronizers and glitch detection.
- **drive_control_tb.vhd:** self-checking tests for PWM duty, ramp, reversal through zero
  (checked on every clock by a monitor process), watchdog trip/latch/re-arm, auto mode in all
  four directions, output inversion, quadrature counting both ways and glitch rejection.
- **Block design:** two more AXI GPIOs (`drive_io` at 0x41220000, `drive_status` at
  0x41230000). The guidance bus now feeds both the LEDs and `drive_control`.
- **Firmware:** a CRC-checked drive packet (`0xC1 'D'`) that validates values, toggles the
  watchdog heartbeat and returns encoder counts and drive status.
- **Host:** `motor-test` wiring diagnosis, and keyboard/auto driving in `show --drive` with a
  0.35 s dead-man on manual keys.
