"""Capture, replay and display the ECE 520 LiDAR scan processor."""
import argparse
from contextlib import ExitStack
import csv
from itertools import groupby
import math
from pathlib import Path
import re
import sys
from time import monotonic, perf_counter, sleep

from lidar_serial import (
    C1, NO_RETURN, QUEUE_DEPTH, Direction, Guidance, GuidanceReason, Point, Zybo,
    count_delta, open_serial, reduce_scan, reference, reference_guidance, reference_sectors,
    verify_results, verify_statistics,
)

DEADMAN_S = 0.35

CSV_FIELDS = ("frame", "angle_deg", "distance_mm")
HALF_LIMIT = 12
GUIDANCE_REASON_TEXT = {
    GuidanceReason.CLEARANCE: "Based on sector clearance",
    GuidanceReason.TURN_HELD: "Held by 150 mm turn margin",
    GuidanceReason.FRONT_UNKNOWN: "No valid front return",
    GuidanceReason.ALL_BLOCKED: "No clear direction",
}
GUIDANCE_LEDS = {
    Direction.STOP: "LD1–LD3 off",
    Direction.FORWARD: "LD1",
    Direction.LEFT: "LD2",
    Direction.RIGHT: "LD3",
}
TEST_POINTS = [
    Point(0, 500), Point(90, 1000), Point(180, 1000), Point(270, 1000),
    Point(30, 700), Point(330, 700), Point(0, 701), Point(31, 600),
    Point(359, 8000), Point(45, 2000), Point(0, 100), Point(90, 12000),
    Point(0, 0), Point(0, 99), Point(0, 12001), Point(360, 500), Point(65535, 0)
]


def load_scans(path):
    with open(path, encoding="utf-8-sig", newline="") as stream:
        reader = csv.DictReader(stream)
        if not set(CSV_FIELDS).issubset(reader.fieldnames or []):
            raise ValueError(f"{path}: expected CSV columns {', '.join(CSV_FIELDS)}")
        previous_id = -1
        for frame_id, rows in groupby(reader, lambda row: int(row["frame"])):
            if frame_id <= previous_id:
                raise ValueError(f"{path}: frame numbers must appear in increasing order")
            points = [Point(int(row["angle_deg"]), int(row["distance_mm"])) for row in rows]
            if not all(0 <= angle <= 65535 and 0 <= distance <= 65535 for angle, distance in points):
                raise ValueError(f"{path}: scan values must be unsigned 16-bit integers")
            previous_id = frame_id
            yield points
        if previous_id == -1:
            raise ValueError(f"{path}: empty capture")


def capture(args):
    with C1(args.lidar) as source, open(args.record, "x", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(CSV_FIELDS)
        for frame in range(args.frames):
            points = source.read_scan()
            writer.writerows((frame, angle, distance) for angle, distance in points)
            print(f"Frame {frame + 1}/{args.frames}: {len(points)} C1 measurements", flush=True)
    print(f"Saved {args.record}")


def import_sdk_capture(args):
    """Convert complete scan groups from the official ultra_simple text output."""
    row_pattern = re.compile(r"^\s*(S)?\s*theta:\s*([\d.]+)\s+Dist:\s*([\d.]+)\s+Q:")
    with args.log.open("rb") as stream:
        prefix = stream.read(3)
    encoding = "utf-16" if prefix.startswith((b"\xff\xfe", b"\xfe\xff")) else "utf-8-sig"
    frame = None
    scan_count = 0
    with args.log.open(encoding=encoding) as source, args.record.open(
        "x", encoding="utf-8", newline=""
    ) as destination:
        writer = csv.writer(destination)
        writer.writerow(CSV_FIELDS)
        for line in source:
            match = row_pattern.match(line)
            if not match:
                continue
            if match[1]:
                if frame:
                    writer.writerows((scan_count, angle, distance) for angle, distance in frame)
                    scan_count += 1
                frame = []
            if frame is not None:
                angle = math.floor(float(match[2]) + 0.5) % 360
                distance = math.floor(float(match[3]) + 0.5)
                frame.append(Point(angle, distance))
    if not scan_count:
        raise ValueError("The SDK log contained no complete scan between start markers")
    print(f"Saved {scan_count} completed scans from the SDK log to {args.record}")


def self_test(args):
    with open_serial(args.zybo, 115200) as port:
        port.reset_input_buffer()
        board = Zybo(port)
        sweep = [Point(angle, 1_000 + (angle * 73) % 10_001) for angle in range(360)]
        near_points = [Point(0, 700), Point(180, 300)]
        for name, points, threshold in (
            ("Limits, sectors and rejected points", TEST_POINTS, 700),
            ("All 360 ROM angles, 23 batches", sweep, 700),
            ("Threshold equality", near_points, 700),
            ("One millimeter below the front return", near_points, 699),
        ):
            results, stats = board.process(points, threshold)
            verify_results(points, results, threshold)
            verify_statistics(points, stats)
            print(f"PASS | {name} | {len(results)} results | PS + PL {stats.processing_us} us")
            print(f"  Queues peaked at {stats.input_peak} in / {stats.output_peak} out"
                  f" | {stats.work_cycles} advance cycles / {stats.stall_cycles} stall cycles")
            if threshold == 700 and points is near_points:
                print("Observe LD0 on. The following test turns it off.", flush=True)
                sleep(2)
        print("Observe LD0 off.")
        if args.guidance:
            check_guidance(board)


def check_guidance(board):
    for name, distances, direction, reason in (
        ("Clear front", (1200, 1000, 1000), Direction.FORWARD, GuidanceReason.CLEARANCE),
        ("Initial tie", (650, 1000, 1000), Direction.LEFT, GuidanceReason.CLEARANCE),
        ("Right gains 149 mm", (650, 1000, 1149), Direction.LEFT, GuidanceReason.TURN_HELD),
        ("Right gains 150 mm", (650, 1000, 1150), Direction.RIGHT, GuidanceReason.CLEARANCE),
        ("Left gains 149 mm", (650, 1299, 1150), Direction.RIGHT, GuidanceReason.TURN_HELD),
        ("Left gains 150 mm", (650, 1300, 1150), Direction.LEFT, GuidanceReason.CLEARANCE),
        ("Blocked sides", (650, 700, 700), Direction.STOP, GuidanceReason.ALL_BLOCKED),
        ("Unknown front", (0, 1000, 1150), Direction.STOP, GuidanceReason.FRONT_UNKNOWN),
    ):
        points = [Point(angle, distance) for angle, distance in zip((0, 270, 90), distances)]
        results, stats = board.process(points, 700)
        verify_results(points, results, 700)
        verify_statistics(points, stats)
        expected = Guidance(direction, reason)
        if stats.guidance is None:
            raise RuntimeError("Guidance telemetry unavailable. Program the updated bitstream and ARM application.")
        if stats.guidance != expected:
            raise RuntimeError(f"{name}: FPGA returned {stats.guidance}, expected {expected}")
        print(f"PASS | {name} | {direction.name.title()} | {GUIDANCE_REASON_TEXT[reason]}"
              f" | {GUIDANCE_LEDS[direction]}", flush=True)
        sleep(2)


def ask_yes(prompt):
    while True:
        answer = input(f"{prompt} [y/n] ").strip().lower()
        if answer in ("y", "n"):
            return answer == "y"


def motor_test(args):
    """Spin each wheel both ways and check DIR polarity and encoder wiring."""
    print("Wheel bring-up test")
    print("  1. Prop the rover up so BOTH drive wheels spin freely in the air.")
    print("  2. Connect the motor battery to the Cytron. Keep a hand near its plug.")
    input("Press Enter to start, or Ctrl+C to cancel... ")
    invert = dict(invert_left=args.invert_left, invert_right=args.invert_right)
    findings = []
    rolls_forward = {"left": True, "right": True}
    with open_serial(args.zybo, 115200) as port:
        port.reset_input_buffer()
        board = Zybo(port)
        state = board.drive(False, **invert)     # a disarm also clears a watchdog trip
        try:
            for wheel, sign in (("left", 1), ("left", -1), ("right", 1), ("right", -1)):
                duty = sign * args.duty
                left, right = (duty, 0) if wheel == "left" else (0, duty)
                name = f"{wheel.title()} wheel {'forward' if sign > 0 else 'reverse'}"
                print(f"\n{name}: spinning for {args.seconds:.1f} s at duty {args.duty}/255")
                start = state
                stop_at = monotonic() + args.seconds
                while monotonic() < stop_at:
                    state = board.drive(True, False, left, right, **invert)
                    sleep(0.1)
                state = board.drive(False, **invert)
                sleep(0.6)
                state = board.drive(False, **invert)
                moved_left = count_delta(state.left_count, start.left_count)
                moved_right = count_delta(state.right_count, start.right_count)
                print(f"  encoder counts: left {moved_left:+d}, right {moved_right:+d}"
                      f" | glitches {state.glitches}")
                own, other = (moved_left, moved_right) if wheel == "left" else (moved_right, moved_left)
                pins = "JC1/JC2" if wheel == "left" else "JC3/JC4"
                if sign > 0:
                    rolls_forward[wheel] = ask_yes(
                        f"  Did the {wheel} wheel turn so the rover would roll FORWARD?")
                    if not rolls_forward[wheel]:
                        flag = f"--invert-{wheel}"
                        findings.append(f"{wheel.title()} motor runs backwards: add {flag} "
                                        f"(or swap its two motor wires on the Cytron)")
                # Judge the encoder against the wheel's real motion, not the command.
                physical = sign if rolls_forward[wheel] else -sign
                if abs(own) < 20:
                    if abs(other) >= 20:
                        findings.append("Encoders are swapped: exchange the left (JC1/JC2) and "
                                        "right (JC3/JC4) encoder wires")
                    else:
                        findings.append(f"{wheel.title()} encoder did not count: check its VCC, "
                                        f"GND and A/B wires on {pins}")
                elif physical * own < 0:
                    findings.append(f"{wheel.title()} encoder counts backwards: swap its A and B "
                                    f"wires on {pins}")
        finally:
            board.drive(False, **invert)
    print("\nResult")
    if findings:
        for finding in dict.fromkeys(findings):
            print(f"  FIX  {finding}")
        print("Make the fix, then run motor-test again.")
    else:
        print("  PASS  Both motors spin the right way and both encoders count correctly.")
        flags = " ".join(f"--invert-{w}" for w, on in (("left", args.invert_left),
                                                        ("right", args.invert_right)) if on)
        print(f"  Use these flags with show --drive: {flags or '(none needed)'}")


def synthetic_scans():
    """Generate test fixtures for a room and optional box with known geometry."""
    for box_present in [False] * 12 + [True] * 18:
        points = []
        for degree in range(360):
            angle = math.radians(degree)
            dx, dy = math.cos(angle), math.sin(angle)
            walls = []
            if abs(dx) > 1e-9:
                walls.append((3.8 if dx > 0 else -3.2) / dx)
            if abs(dy) > 1e-9:
                walls.append((2.9 if dy > 0 else -2.5) / dy)
            distance = min(walls)
            if box_present and dx > 0:
                box_hit = 0.55 / dx
                if -0.32 <= dy * box_hit <= 0.29:
                    distance = min(distance, box_hit)
            points.append(Point(degree, round(distance * 1000)))
        yield points


def show(args):
    import matplotlib.pyplot as plt
    from matplotlib.colors import ListedColormap
    import numpy as np
    from lidar_mapping import (
        CELL_M, HALF_M, UNKNOWN, Pose, cell_to_world, difference, empty_grid, inside,
        merge_saved_views, plan_path, scan_grid, travel_mask, world_to_cell,
    )

    pose = Pose(*args.pose)
    color_free, color_wall, color_unknown = "#afded5", "#142c35", "#eef1f2"
    channels = ExitStack()
    with channels:
        board = None
        if args.zybo:
            board_port = channels.enter_context(open_serial(args.zybo, 115200))
            board_port.reset_input_buffer()
            board = Zybo(board_port)
        lidar = None
        if args.lidar:
            lidar = channels.enter_context(C1(args.lidar))
            label = "LIVE C1"
            frames = iter(lidar.read_scan, None)
        elif args.replay:
            label = "CSV REPLAY"
            frames = load_scans(args.replay)
        else:
            label = "SYNTHETIC INPUT"
            frames = synthetic_scans()

        if args.drive and board is None:
            raise ValueError("--drive needs --zybo")
        drive = {"armed": False, "auto": False, "manual": (0, 0), "key_time": 0.0,
                 "state": None, "origin": None, "message": "Space arms · A auto · arrows drive · X stop"}
        invert = dict(invert_left=args.invert_left, invert_right=args.invert_right)
        if args.drive:
            # Always leave the motors disarmed, even after an error or a closed window.
            channels.callback(lambda: board.drive(False, **invert))
            drive["state"] = drive["origin"] = board.drive(False, **invert)

        def send_drive():
            if not args.drive:
                return
            if not drive["armed"]:
                state = board.drive(False, **invert)
            elif drive["auto"]:
                state = board.drive(True, True, args.cruise, args.turn, **invert)
            else:
                fresh = monotonic() - drive["key_time"] < DEADMAN_S
                left, right = drive["manual"] if fresh else (0, 0)
                state = board.drive(True, False, left, right, **invert)
            if state.tripped:
                drive["armed"] = False
                drive["message"] = "Watchdog stopped the motors · Space re-arms"
                state = board.drive(False, **invert)
            drive["state"] = state

        def process(points):
            if board is None:
                return [reference(point, args.near_mm) for point in points], None
            results, stats = board.process(points, args.near_mm)
            verify_results(points, results, args.near_mm)
            verify_statistics(points, stats)
            return results, stats

        saved = empty_grid()
        for path, x, y, yaw in args.view:
            view_pose = Pose(float(x), float(y), float(yaw))
            last_scan = None
            for points in load_scans(path):
                last_scan = points
            results, _ = process(reduce_scan(last_scan, args.step))
            merge_saved_views(saved, scan_grid(results, view_pose))

        grid = saved.copy()
        baseline = None
        route_start, route_goal = None, None
        route = []
        route_message = ""
        figures_backend = plt.get_backend().lower()
        interactive = figures_backend not in {"agg", "cairo", "pdf", "pgf", "ps", "svg", "template"}
        if not interactive and args.save is None:
            raise RuntimeError("Display backend is unavailable. Provide --save map.png for a file.")
        if not interactive and args.lidar and args.frames is None:
            raise ValueError("Headless live capture requires --frames to set a stopping point")

        if args.drive:
            # Arrow keys drive the rover, so stop matplotlib using them for view history.
            for keymap in ("keymap.back", "keymap.forward"):
                plt.rcParams[keymap] = [k for k in plt.rcParams[keymap] if k not in ("left", "right")]
        from matplotlib.patches import Circle, Wedge

        BG, PANEL, EDGE = "#0b1118", "#121c26", "#22313f"
        TEXT, MUTED = "#e3edf3", "#8197a8"
        CYAN, RED, GREEN, AMBER = "#3dd6c6", "#ff5c5c", "#38d27f", "#ffb547"
        plt.rcParams.update({"font.family": "DejaVu Sans", "text.color": TEXT,
                             "axes.labelcolor": MUTED, "xtick.color": MUTED, "ytick.color": MUTED})
        fig = plt.figure(figsize=(12.2, 7.0), dpi=100, facecolor=BG)
        try:
            fig.canvas.manager.set_window_title("ECE 520 · FPGA LiDAR Mapper")
        except Exception:
            pass
        try:
            fig.canvas.manager.window.state("zoomed")      # TkAgg on Windows: open maximized
        except Exception:
            try:
                fig.canvas.manager.window.showMaximized()  # Qt backends
            except Exception:
                pass
        layout_grid = fig.add_gridspec(
            3, 2, width_ratios=(2.05, 1), height_ratios=(1.15, 1.0, 1.05),
            left=0.035, right=0.985, top=0.835, bottom=0.135, wspace=0.07, hspace=0.30)
        ax = fig.add_subplot(layout_grid[:, 0])
        prox_ax = fig.add_subplot(layout_grid[0, 1])
        guide_ax = fig.add_subplot(layout_grid[1, 1])
        pipe_ax = fig.add_subplot(layout_grid[2, 1])
        for card in (ax, prox_ax, guide_ax, pipe_ax):
            card.set_facecolor(PANEL)
            for spine in card.spines.values():
                spine.set_color(EDGE)
        for card in (guide_ax, pipe_ax):
            card.set_xticks([]); card.set_yticks([])
            card.set_xlim(0, 1); card.set_ylim(0, 1)

        engine = "ZYBO FPGA" if board else "PYTHON REFERENCE"
        fig.text(0.035, 0.945, "FPGA-Assisted LiDAR Room Mapping", fontsize=19, fontweight="bold",
                 va="center")
        fig.text(0.035, 0.898, "RPLIDAR C1  →  Zybo Z7-10 ARM  →  custom VHDL pipeline  →  live map",
                 fontsize=11, color=MUTED, va="center")
        source_color = GREEN if label == "LIVE C1" else AMBER
        fig.text(0.985, 0.945, f"●  {label}", fontsize=12, fontweight="bold", color=source_color,
                 ha="right", va="center")
        fig.text(0.985, 0.898, f"processed on {engine}", fontsize=10, color=MUTED, ha="right",
                 va="center")

        # Map card: occupancy grid, live returns, range rings and the FPGA's front zone.
        display = ax.imshow(
            grid, origin="lower", extent=(-HALF_M, HALF_M, -HALF_M, HALF_M), vmin=-1, vmax=1,
            cmap=ListedColormap([PANEL, "#14302f", "#1d5a55"]), interpolation="nearest", zorder=1,
            alpha=0.9)
        ax.set_aspect("equal")
        ax.tick_params(labelsize=8, length=0)
        ax.set_xlabel("x  (m)", fontsize=9); ax.set_ylabel("y  (m)", fontsize=9)
        view = {"radius": min(3.0, args.radius)}
        trail = []
        rings = []
        for meters in range(1, 13):
            ring = Circle((pose.x_m, pose.y_m), meters, fill=False, color=EDGE, lw=0.8,
                          ls=(0, (2, 3)), zorder=2)
            ax.add_patch(ring)
            rings.append(ax.text(pose.x_m + meters * 0.707, pose.y_m + meters * 0.707,
                                 f"{meters} m", fontsize=7.5, color=MUTED, zorder=2,
                                 clip_on=True))
        near_m = args.near_mm / 1000
        # C1 angles run clockwise; map angles counterclockwise from +x, so sector a maps to yaw - a.
        sector_wedges = {}
        for name, first, last in (("Front", -30, 30),):
            wedge = Wedge((pose.x_m, pose.y_m), near_m, pose.yaw_deg + first,
                          pose.yaw_deg + last, color=GREEN, alpha=0.10, lw=0, zorder=2)
            ax.add_patch(wedge)
            sector_wedges[name] = wedge
        ax.add_patch(Circle((pose.x_m, pose.y_m), near_m, fill=False, color=AMBER, lw=1.1,
                            ls="--", alpha=0.8, zorder=3))
        trail_dots = ax.scatter([], [], s=6, c=CYAN, alpha=0.28, edgecolors="none", zorder=4)
        returns = ax.scatter([], [], s=11, c=CYAN, edgecolors="none", zorder=4)
        near_returns = ax.scatter([], [], s=22, c=RED, edgecolors="none", zorder=5)
        heading = math.radians(pose.yaw_deg)
        ax.annotate("", xy=(pose.x_m + 0.45 * math.cos(heading), pose.y_m + 0.45 * math.sin(heading)),
                    xytext=(pose.x_m, pose.y_m), zorder=7,
                    arrowprops=dict(arrowstyle="-|>", color=AMBER, lw=2))
        label_r = near_m + 0.28
        ax.text(pose.x_m + label_r * math.cos(heading), pose.y_m + label_r * math.sin(heading),
                "FRONT", fontsize=8, color=AMBER, fontweight="bold", ha="center", va="center",
                zorder=7, clip_on=True)
        ax.scatter([pose.x_m], [pose.y_m], s=110, c=AMBER, edgecolors=BG, linewidths=2, zorder=8)
        route_line, = ax.plot([], [], color="#ffd166", linewidth=2.6, zorder=6)
        changes = ax.scatter([], [], c="#d66bff", s=10, zorder=4)
        legend_items = [("●", CYAN, "live returns"), ("●", RED, "inside stop zone"),
                        ("■", "#1d5a55", "occupied cells"), ("■", "#14302f", "free space"),
                        ("- -", AMBER, f"{near_m:.2f} m front stop zone")]
        from matplotlib.patches import FancyBboxPatch
        ax.add_patch(FancyBboxPatch((0.008, 0.80), 0.25, 0.188, transform=ax.transAxes,
                                    boxstyle="round,pad=0.004", color=BG, alpha=0.82, zorder=8))
        for row, (mark, color, text) in enumerate(legend_items):
            ax.text(0.015, 0.975 - row * 0.038, mark, transform=ax.transAxes, color=color,
                    fontsize=10, va="top", fontweight="bold", zorder=9)
            ax.text(0.055, 0.975 - row * 0.038, text, transform=ax.transAxes, color=MUTED,
                    fontsize=8.5, va="top", zorder=9)
        ax.set_title("Live occupancy map", loc="left", fontsize=12, color=TEXT, pad=8,
                     fontweight="bold")

        # Proximity card: nearest return per sector as bars against the stop threshold.
        sector_names = ("Front", "Right", "Left", "Rear")
        bars = prox_ax.barh(range(4), [0] * 4, height=0.58, color=GREEN, zorder=3)
        prox_ax.set_yticks(range(4), sector_names, fontsize=10)
        prox_ax.invert_yaxis()
        prox_ax.set_xlim(0, 3.0)
        prox_ax.tick_params(axis="x", labelsize=8, length=0)
        prox_ax.tick_params(axis="y", length=0, colors=TEXT)
        prox_ax.grid(axis="x", color=EDGE, lw=0.8, zorder=0)
        prox_ax.axvline(near_m, color=AMBER, ls="--", lw=1.3, zorder=4)
        prox_ax.set_xlabel("nearest return per sector  (m)", fontsize=8.5)
        prox_ax.set_title("Proximity", loc="left", fontsize=12, fontweight="bold", color=TEXT, pad=8)
        warning = prox_ax.text(1.0, 1.035, "", transform=prox_ax.transAxes, ha="right",
                               va="bottom", fontsize=11, fontweight="bold")
        bar_labels = [prox_ax.text(0, i, "", va="center", fontsize=9.5, color=TEXT,
                                   fontweight="bold", zorder=5) for i in range(4)]

        # Guidance card: the FPGA's registered decision and a mirror of the Zybo LEDs.
        guide_title = "FPGA guidance" if board else "Reference guidance"
        guide_ax.text(0.04, 0.9, guide_title, fontsize=12, fontweight="bold", va="top")
        arrow_text = guide_ax.text(0.15, 0.47, "", fontsize=46, ha="center", va="center",
                                   fontweight="bold")
        direction_text = guide_ax.text(0.31, 0.56, "", fontsize=22, fontweight="bold", va="center")
        reason_text = guide_ax.text(0.31, 0.38, "", fontsize=10, color=MUTED, va="center")
        guide_ax.text(0.04, 0.13, "Zybo LEDs", fontsize=9, color=MUTED, va="center")
        led_patches = []
        for i, name in enumerate(("LD0 obstacle", "LD1 fwd", "LD2 left", "LD3 right")):
            x = 0.30 + i * 0.18
            led, = guide_ax.plot([x], [0.13], "o", markersize=13, color=EDGE, zorder=3)
            led_patches.append(led)
            guide_ax.text(x + 0.045, 0.13, name.split()[0], fontsize=8, color=MUTED, va="center")

        # Hardware card: what the PL did for this scan.
        pipe_ax.text(0.04, 0.9, "FPGA pipeline · this scan" if board else "Processing · this scan",
                     fontsize=12, fontweight="bold", va="top")
        counters = pipe_ax.text(0.04, 0.74, "", fontsize=10, family="DejaVu Sans Mono",
                                va="top", linespacing=1.4)
        verified_text = fig.text(0.985, 0.025, "", fontsize=10, fontweight="bold", va="center",
                                 ha="right")
        drive_text = pipe_ax.text(0.58, 0.72, "", va="top", family="DejaVu Sans Mono", fontsize=9,
                                  linespacing=1.5)

        footer = fig.text(0.035, 0.06, "", fontsize=9.5, color=MUTED, va="center")
        fig.text(0.035, 0.025, "B  baseline for change detection   ·   click two free cells  A* route"
                 "   ·   R  clear route", fontsize=8.5, color="#5d7282", va="center")
        previous_direction = Direction.STOP

        def show_drive():
            state = drive["state"]
            if not args.drive or state is None:
                return
            mode = "AUTO" if drive["auto"] else "MANUAL"
            armed = "ARMED" if drive["armed"] else "SAFE"
            sign = lambda reverse: "-" if reverse else "+"
            left = count_delta(state.left_count, drive["origin"].left_count)
            right = count_delta(state.right_count, drive["origin"].right_count)
            drive_text.set_text(
                f"Drive {armed} · {mode}\n"
                f"Duty  L {sign(state.left_reverse)}{state.left_duty:<3d}"
                f" R {sign(state.right_reverse)}{state.right_duty:<3d}\n"
                f"Enc   L {left:+6d} R {right:+6d}\n"
                f"{drive['message']}"
            )
            drive_text.set_color(RED if drive["armed"] else MUTED)

        def update_route():
            nonlocal route, route_message
            if route_start is not None and route_goal is not None:
                route = plan_path(travel_mask(grid, args.clearance), route_start, route_goal)
                route_message = "Route found" if route else "No route through observed free space"
            elif route_start is not None:
                route, route_message = [], "Select the destination"
            else:
                route, route_message = [], ""
            if route:
                route_line.set_data(*zip(*(cell_to_world(*cell) for cell in route)))
            else:
                route_line.set_data([], [])

        def click(event):
            nonlocal route_start, route_goal
            toolbar = getattr(fig.canvas, "toolbar", None)
            if event.inaxes != ax or event.button != 1 or getattr(toolbar, "mode", ""):
                return
            cell = world_to_cell(event.xdata, event.ydata)
            if not inside(*cell) or not travel_mask(grid, args.clearance)[cell]:
                return
            if route_start is None or route_goal is not None:
                route_start, route_goal = cell, None
            else:
                route_goal = cell
            update_route()
            fig.canvas.draw_idle()

        def keypress(event):
            nonlocal baseline, route_start, route_goal
            if args.drive:
                d, t = args.manual_duty, args.turn
                if event.key == " ":
                    drive["armed"] = not drive["armed"]
                    drive["message"] = "ARMED" if drive["armed"] else "Disarmed"
                elif event.key == "x":
                    drive["armed"] = False
                    drive["message"] = "Stopped with X"
                elif event.key == "a":
                    drive["auto"] = not drive["auto"]
                    drive["message"] = "Auto: FPGA steers" if drive["auto"] else "Manual: hold arrows"
                elif event.key in ("up", "down", "left", "right") and not drive["auto"]:
                    drive["manual"] = {"up": (d, d), "down": (-d, -d),
                                       "left": (-t, t), "right": (t, -t)}[event.key]
                    drive["key_time"] = monotonic()
            if event.key == "b":
                baseline = grid.copy()
            if event.key == "r":
                route_start, route_goal = None, None
                update_route()
                fig.canvas.draw_idle()

        last_update = None

        def update(points, index):
            nonlocal grid, last_update, previous_direction
            if args.yaw_offset:
                # Rotate the scan so angle 0 points along the rover's nose.
                points = [Point((p.angle_deg + args.yaw_offset) % 360, p.distance_mm)
                          if p.angle_deg < 360 else p for p in points]
            selected = reduce_scan(points, args.step)
            if not selected:
                return
            start = perf_counter()
            results, stats = process(selected)
            exchange_ms = 1000 * (perf_counter() - start)
            observation = scan_grid(results, pose)
            grid = np.where(observation == UNKNOWN, saved, observation)
            display.set_data(grid)
            if route_start is not None and route_goal is not None:
                allowed = travel_mask(grid, args.clearance)
                if not route or any(not allowed[cell] for cell in route):
                    update_route()
            if baseline is not None:
                rows, cols = np.nonzero(difference(baseline, grid))
                changes.set_offsets(
                    np.column_stack(((cols + 0.5) * CELL_M - HALF_M,
                                     (rows + 0.5) * CELL_M - HALF_M))
                )
            sectors = stats.sectors if stats else reference_sectors(selected)
            front_known = sectors.front_mm != NO_RETURN
            is_near = front_known and sectors.front_mm <= args.near_mm

            # Live returns in map coordinates (same transform as scan_grid).
            yaw = math.radians(pose.yaw_deg)
            c, s_ = math.cos(yaw), math.sin(yaw)
            far_xy, near_xy, distances = [], [], []
            for point in results:
                if not point.flags & 1:
                    continue
                x, y = point.x_mm / 1000, -point.y_mm / 1000
                xy = (pose.x_m + c * x - s_ * y, pose.y_m + s_ * x + c * y)
                (near_xy if point.flags & 2 else far_xy).append(xy)
                distances.append(math.hypot(x, y))
            returns.set_offsets(np.array(far_xy).reshape(-1, 2))
            # Keep the previous few scans faintly so outlines read as solid walls.
            trail.append(far_xy + near_xy)
            del trail[:-5]
            history = [xy for scan in trail[:-1] for xy in scan]
            trail_dots.set_offsets(np.array(history).reshape(-1, 2))
            near_returns.set_offsets(np.array(near_xy).reshape(-1, 2))

            # Zoom to fit the room, smoothly.
            if distances:
                wanted = min(args.radius, max(2.0, 1.2 * float(np.percentile(distances, 95))))
                view["radius"] += 0.25 * (wanted - view["radius"])
            r = view["radius"]
            ax.set_xlim(pose.x_m - r, pose.x_m + r)
            ax.set_ylim(pose.y_m - r, pose.y_m + r)

            # Proximity bars and sector wedges.
            for i, (name, distance) in enumerate(zip(sector_names, sectors[2:])):
                known = distance != NO_RETURN
                meters = distance / 1000 if known else 0
                close = known and distance <= args.near_mm
                color = RED if close else (GREEN if known else EDGE)
                bars[i].set_width(min(meters, 3.0))
                bars[i].set_color(color)
                bar_labels[i].set_text(f"{meters:.2f} m" if known else "no return")
                inside_bar = known and meters >= 2.3
                bar_labels[i].set_x(min(meters, 3.0) - 0.06 if inside_bar else
                                    (meters + 0.06 if known else 0.06))
                bar_labels[i].set_ha("right" if inside_bar else "left")
                bar_labels[i].set_color(BG if inside_bar else TEXT)
                if name in sector_wedges:
                    sector_wedges[name].set_color(RED if close else GREEN)
                    sector_wedges[name].set_alpha(0.30 if close else 0.12)
            if not front_known:
                warning.set_text("NO FRONT RETURN"); warning.set_color(MUTED)
            else:
                warning.set_text("⚠  FRONT OBSTACLE" if is_near else "✓  FRONT CLEAR")
                warning.set_color(RED if is_near else GREEN)

            if stats is None:
                guidance = reference_guidance(sectors, args.near_mm, previous_direction)
                previous_direction = guidance.direction
            else:
                guidance = stats.guidance
            arrows = {Direction.FORWARD: "↑", Direction.LEFT: "←", Direction.RIGHT: "→",
                      Direction.STOP: "■"}
            if guidance is None:
                arrow_text.set_text("?"); arrow_text.set_color(MUTED)
                direction_text.set_text("Unavailable"); direction_text.set_color(MUTED)
                reason_text.set_text("Update bitstream and ARM app")
                lit = (is_near, False, False, False)
            else:
                tone = RED if guidance.direction == Direction.STOP else GREEN
                arrow_text.set_text(arrows[guidance.direction]); arrow_text.set_color(tone)
                direction_text.set_text(guidance.direction.name.title()); direction_text.set_color(tone)
                reason_text.set_text(GUIDANCE_REASON_TEXT[guidance.reason])
                lit = (is_near, guidance.direction == Direction.FORWARD,
                       guidance.direction == Direction.LEFT, guidance.direction == Direction.RIGHT)
            for led, on, on_color in zip(led_patches, lit, (RED, GREEN, GREEN, GREEN)):
                led.set_color(on_color if on else EDGE)
                led.set_markeredgecolor("#ffffff" if on else EDGE)

            dropped = lidar.discarded if lidar else 0
            now = perf_counter()
            rate = 1 / (now - last_update) if last_update else 0.0
            last_update = now
            if stats:
                counters.set_text(
                    f"ARM + PL time   {stats.processing_us:>5} µs\n"
                    f"Input FIFO      {stats.input_peak:>2}/{QUEUE_DEPTH} peak\n"
                    f"Output FIFO     {stats.output_peak:>2}/{QUEUE_DEPTH} peak\n"
                    f"Advance cycles  {stats.work_cycles:>6}\n"
                    f"Stall cycles    {stats.stall_cycles:>6}"
                )
                verified_text.set_text("✓  FPGA results verified against the Python model, every scan")
                verified_text.set_color(GREEN)
            else:
                counters.set_text(f"Host exchange   {exchange_ms:>5.1f} ms")
                verified_text.set_text("Reference model only (no Zybo connected)")
                verified_text.set_color(AMBER)
            footer.set_text(
                f"Scan {index}   ·   {sectors.valid} valid / {sectors.rejected} rejected points"
                f"   ·   {rate:.1f} scans/s   ·   exchange + check {exchange_ms:.0f} ms"
                + (f"   ·   {dropped} stale scans skipped" if lidar else "")
                + (f"   ·   {route_message}" if route_message else "")
            )
            send_drive()
            show_drive()

        if interactive:
            fig.canvas.mpl_connect("button_press_event", click)
            fig.canvas.mpl_connect("key_press_event", keypress)
            plt.show(block=False)

        for index, points in enumerate(frames, 1):
            if interactive and not plt.fignum_exists(fig.number):
                break
            update(points, index)
            if interactive:
                plt.pause(0.09 if lidar is None else 0.015)
            if args.frames is not None and index >= args.frames:
                break
        if args.save is not None:
            fig.savefig(args.save, dpi=160)
            print(f"Saved {args.save}")
        if interactive and plt.fignum_exists(fig.number):
            plt.show()


def positive_int(value):
    result = int(value)
    if result < 1:
        raise argparse.ArgumentTypeError("must be a positive integer")
    return result


def duty_value(value):
    result = int(value)
    if not 0 <= result <= 255:
        raise argparse.ArgumentTypeError("must be 0-255")
    return result


def add_invert_flags(parser):
    parser.add_argument("--invert-left", action="store_true",
                        help="Reverse the left motor's DIR signal")
    parser.add_argument("--invert-right", action="store_true",
                        help="Reverse the right motor's DIR signal")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(required=True)
    ports = commands.add_parser("ports", help="List serial ports")
    ports.set_defaults(run=lambda _: list_ports())
    acquire = commands.add_parser("capture", help="Save real C1 measurements as CSV")
    acquire.add_argument("--lidar", required=True)
    acquire.add_argument("--record", required=True, type=Path)
    acquire.add_argument("--frames", type=positive_int, default=30)
    acquire.set_defaults(run=capture)
    import_log = commands.add_parser("import-sdk-log", help="Convert an ultra_simple capture to CSV")
    import_log.add_argument("--log", required=True, type=Path)
    import_log.add_argument("--record", required=True, type=Path)
    import_log.set_defaults(run=import_sdk_capture)
    test = commands.add_parser("self-test", help="Send known measurements to the board")
    test.add_argument("--zybo", required=True)
    test.add_argument("--guidance", action="store_true",
                      help="Verify eight FPGA guidance decisions and their reasons")
    test.set_defaults(run=self_test)
    view = commands.add_parser("show", help="Display live, captured, or synthetic measurements")
    source = view.add_mutually_exclusive_group(required=True)
    source.add_argument("--lidar", metavar="PORT")
    source.add_argument("--replay", type=Path)
    source.add_argument("--synthetic", action="store_true")
    target = view.add_mutually_exclusive_group(required=True)
    target.add_argument("--zybo", metavar="PORT")
    target.add_argument("--reference", action="store_true")
    view.add_argument("--pose", nargs=3, type=float, default=(0, 0, 0),
                      metavar=("X_M", "Y_M", "YAW_DEG"))
    view.add_argument("--view", nargs=4, action="append", default=[],
                      metavar=("CSV", "X_M", "Y_M", "YAW_DEG"))
    view.add_argument("--near-mm", type=int, default=700,
                      metavar="100..12000")
    view.add_argument("--step", type=int, choices=(1, 2, 3, 4, 5), default=2)
    view.add_argument("--clearance", type=float, default=0.20, metavar="M")
    view.add_argument("--radius", type=float, default=5.0, metavar="M")
    view.add_argument("--frames", type=positive_int)
    view.add_argument("--save", type=Path)
    view.add_argument("--yaw-offset", type=int, default=0, metavar="DEG",
                      help="Rotate LiDAR angles so 0 deg is the rover's nose")
    drive_group = view.add_argument_group("rover driving (needs the build_rover bitstream)")
    drive_group.add_argument("--drive", action="store_true",
                             help="Enable keyboard driving: Space arm, A auto, arrows, X stop")
    drive_group.add_argument("--cruise", type=duty_value, default=70,
                             help="Auto-mode forward duty 0-255 (default 70)")
    drive_group.add_argument("--turn", type=duty_value, default=80,
                             help="Pivot-turn duty 0-255 (default 80)")
    drive_group.add_argument("--manual-duty", type=duty_value, default=90,
                             help="Arrow-key forward/back duty 0-255 (default 90)")
    add_invert_flags(drive_group)
    view.set_defaults(run=show)
    wheels = commands.add_parser("motor-test", help="Spin each wheel and check motor and encoder wiring")
    wheels.add_argument("--zybo", required=True)
    wheels.add_argument("--duty", type=duty_value, default=80)
    wheels.add_argument("--seconds", type=float, default=1.5)
    add_invert_flags(wheels)
    wheels.set_defaults(run=motor_test)
    args = parser.parse_args()
    if args.run is show and (not 0 <= args.clearance <= 1 or not 1 <= args.radius <= HALF_LIMIT):
        parser.error("--clearance must be 0–1 m and --radius must be 1–12 m")
    if args.run is show and not 100 <= args.near_mm <= 12000:
        parser.error("--near-mm must be 100–12000")
    if getattr(args, "lidar", None) and getattr(args, "zybo", None):
        if args.lidar.casefold() == args.zybo.casefold():
            parser.error("Use separate serial ports for C1 and Zybo")
    try:
        args.run(args)
    except (OSError, RuntimeError, ValueError, ImportError) as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 1
    except KeyboardInterrupt:
        return 130
    return 0


def list_ports():
    from serial.tools.list_ports import comports
    for port in sorted(comports()):
        print(f"{port.device:14s} {port.description}")


if __name__ == "__main__":
    sys.exit(main())
