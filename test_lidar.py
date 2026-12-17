import argparse
from binascii import crc_hqx
import math
from pathlib import Path
import re
import struct
from tempfile import TemporaryDirectory
import unittest

ROOT = Path(__file__).resolve().parent

from lidar_demo import import_sdk_capture, load_scans
from lidar_mapping import (
    FREE, OCCUPIED, UNKNOWN, Pose, difference, empty_grid, plan_path, scan_grid,
    travel_mask, world_to_cell,
)
from lidar_serial import (
    C1Decoder, NO_RETURN, Direction, Guidance, GuidanceReason, Point, Result,
    ScanStats, SectorStats, Zybo, reduce_scan, reference, reference_guidance,
    reference_sectors, verify_results, verify_statistics,
)


def scan_node(angle_deg, distance_mm, start=False):
    return struct.pack("<BHH", 1 if start else 2, (round(angle_deg * 64) << 1) | 1,
                       round(distance_mm * 4))


class ProtocolTests(unittest.TestCase):
    def test_c1_standard_nodes_split_over_serial_reads(self):
        decoder = C1Decoder()
        raw = (
            scan_node(10, 1000) + scan_node(1, 1200, True)
            + scan_node(91.125, 500.25) + scan_node(220, 0)
            + scan_node(0, 1300, True)
        )
        frames = []
        for i in range(0, len(raw), 3):
            frames.extend(decoder.feed(raw[i:i + 3]))
        self.assertEqual(frames, [[Point(1, 1200), Point(91, 500), Point(220, 0)]])
        self.assertEqual(decoder.skipped_bytes, 0)

    def test_reduction_prefers_valid_nearest_return(self):
        points = [Point(0, 0), Point(0, 500), Point(1, 600), Point(2, 1000), Point(2, 999)]
        self.assertEqual(reduce_scan(points), [Point(0, 500), Point(2, 999)])

    def test_reduction_preserves_sector_minima_at_bin_edges(self):
        points = [
            Point(30, 650), Point(31, 400), Point(120, 500), Point(121, 550),
            Point(239, 600), Point(240, 700), Point(329, 800), Point(330, 900),
        ]
        for step in range(1, 6):
            with self.subTest(step=step):
                selected = reduce_scan(points, step)
                self.assertIn(Point(30, 650), selected)
                self.assertEqual(reference_sectors(selected)[2:], (650, 400, 700, 550))

    def test_board_client_telemetry_crc_and_error_packet(self):
        class FakeSerial:
            port = "mock"
            buffer = b""
            bad_crc = False
            firmware_error = 0
            legacy = False
            reply_status = 0x30

            def __init__(self):
                self.thresholds = []

            def write(self, request):
                self_outer.assertEqual(request[:2], b"\xc1B")
                body = request[2:-2]
                self_outer.assertEqual(crc_hqx(body, 65535), struct.unpack("<H", request[-2:])[0])
                count, sequence, near = struct.unpack_from("<HHH", body)
                self.thresholds.append(near)
                self_outer.assertEqual((count, near & 0x7FFF), (2, 700))
                self_outer.assertEqual(body[6:], b"\x00\x00\xf4\x01\x5a\x00\xe8\x03")
                error = 1 if self.legacy and near & 0x8000 else self.firmware_error
                if error:
                    response = struct.pack("<HHBI", sequence, 0, error, 0)
                else:
                    response = struct.pack(
                        "<HHBI6H2I2HhhBhhB", sequence, count, 0 if self.legacy else self.reply_status, 43,
                        2, 0, 500, 1000, 65535, 65535, 8, 0, 1, 2,
                        500, 0, 3, 0, 1000, 1,
                    )
                crc = crc_hqx(response, 65535) ^ int(self.bad_crc)
                self.buffer = b"boot\r\n\xc1V" + response + struct.pack("<H", crc)

            def read(self, count):
                data, self.buffer = self.buffer[:count], self.buffer[count:]
                return data

        self_outer = self
        port = FakeSerial()
        board = Zybo(port)
        points = [Point(0, 500), Point(90, 1000)]
        results, stats = board.process(points, 700)
        self.assertEqual(port.thresholds, [0x8000 | 700])
        self.assertEqual(results, [Result(500, 0, 3), Result(0, 1000, 1)])
        self.assertEqual(stats, ScanStats(
            SectorStats(2, 0, 500, 1000, 65535, 65535), 8, 0, 1, 2, 43,
            Guidance(Direction.RIGHT, GuidanceReason.CLEARANCE),
        ))
        verify_results(points, results, 700)
        verify_statistics(points, stats)
        port.bad_crc = True
        with self.assertRaisesRegex(RuntimeError, "CRC"):
            board.process(points, 700)
        port.bad_crc = False
        port.firmware_error = 3
        with self.assertRaisesRegex(RuntimeError, "command failed"):
            board.process(points, 700)
        port.firmware_error = 0
        port.reply_status = 0x3C
        with self.assertRaisesRegex(RuntimeError, "invalid guidance"):
            board.process(points, 700)

        port = FakeSerial()
        port.legacy = True
        board = Zybo(port)
        for _ in range(2):
            results, stats = board.process(points, 700)
            self.assertIsNone(stats.guidance)
            verify_results(points, results, 700)
        self.assertEqual(port.thresholds, [0x8000 | 700, 700, 700])

    def test_sdk_log_and_csv_replay(self):
        with TemporaryDirectory() as directory:
            log = Path(directory) / "lidar_log.txt"
            capture = Path(directory) / "scan.csv"
            log.write_text(
                "Firmware Ver: 1.01\n"
                "  theta: 300.00 Dist: 800.00 Q: 10\n"
                "S theta: 0.00 Dist: 567.25 Q: 11\n"
                "  theta: 15.56 Dist: 1300.00 Q: 9\n"
                "S theta: 0.05 Dist: 568.00 Q: 10\n",
                encoding="utf-16",
            )
            import_sdk_capture(argparse.Namespace(log=log, record=capture))
            self.assertEqual(list(load_scans(capture)), [[Point(0, 567), Point(16, 1300)]])


class ReferenceTests(unittest.TestCase):
    def test_guidance_holds_until_the_turn_margin(self):
        previous = Direction.STOP
        for front, left, right, direction, reason in (
            (701, 0, 0, Direction.FORWARD, GuidanceReason.CLEARANCE),
            (650, 1000, 1000, Direction.LEFT, GuidanceReason.CLEARANCE),
            (650, 1000, 1149, Direction.LEFT, GuidanceReason.TURN_HELD),
            (650, 1000, 1150, Direction.RIGHT, GuidanceReason.CLEARANCE),
            (650, 1299, 1150, Direction.RIGHT, GuidanceReason.TURN_HELD),
            (650, 1300, 1150, Direction.LEFT, GuidanceReason.CLEARANCE),
            (650, 700, 701, Direction.RIGHT, GuidanceReason.CLEARANCE),
            (700, 700, 700, Direction.STOP, GuidanceReason.ALL_BLOCKED),
            (0, 1100, 1300, Direction.STOP, GuidanceReason.FRONT_UNKNOWN),
        ):
            with self.subTest(front=front, left=left, right=right):
                sectors = reference_sectors([Point(0, front), Point(270, left), Point(90, right)])
                guidance = reference_guidance(sectors, 700, previous)
                self.assertEqual(guidance, Guidance(direction, reason))
                previous = guidance.direction

    def test_all_rom_angles_and_arithmetic(self):
        contents = (ROOT / "trig_rom_pkg.vhd").read_text()
        coeffs = re.findall(r'x"([0-9A-F]{8})"', contents)
        self.assertEqual(len(coeffs), 360)
        for angle, word in enumerate(coeffs):
            cosine, sine = struct.unpack("<hh", bytes.fromhex(word)[::-1])
            for distance in (100, 700, 12000):
                actual = reference(Point(angle, distance), 700)
                self.assertEqual((actual.x_mm, actual.y_mm),
                                 (cosine * distance >> 14, sine * distance >> 14))
                ideal_x = distance * math.cos(math.radians(angle))
                ideal_y = distance * math.sin(math.radians(angle))
                self.assertLessEqual(abs(actual.x_mm - ideal_x), 1.4)
                self.assertLessEqual(abs(actual.y_mm - ideal_y), 1.4)

    def test_front_and_invalid_measurements(self):
        self.assertEqual(reference(Point(360, 700), 700), Result(0, 0, 0))
        self.assertEqual(reference(Point(0, 99), 700), Result(0, 0, 0))
        self.assertEqual(reference(Point(0, 12001), 700), Result(0, 0, 0))
        for angle in (0, 30, 330, 359):
            self.assertEqual(reference(Point(angle, 700), 700).flags, 3)
        for angle in (31, 90, 180, 270, 329):
            self.assertEqual(reference(Point(angle, 700), 700).flags, 1)

    def test_sector_boundaries_and_invalid_samples(self):
        points = [Point(30, 1300), Point(31, 600), Point(120, 500), Point(121, 400),
                  Point(239, 300), Point(240, 700), Point(329, 800), Point(330, 200),
                  Point(359, 400), Point(360, 100), Point(0, 0)]
        self.assertEqual(reference_sectors(points), SectorStats(9, 2, 200, 500, 700, 300))
        expected = ScanStats(
            SectorStats(1, 0, NO_RETURN, NO_RETURN, 700, NO_RETURN), 4, 0, 1, 1, 20,
        )
        verify_statistics([Point(240, 700)], expected)
        with self.assertRaisesRegex(RuntimeError, "sector results"):
            verify_statistics([Point(239, 700)], expected)
        with self.assertRaisesRegex(RuntimeError, "pipeline counters"):
            verify_statistics([Point(240, 700)], expected._replace(output_peak=17))


class MappingTests(unittest.TestCase):
    def test_rays_pose_and_changes(self):
        pose = Pose(0.0, 0.0, 90.0)
        grid = scan_grid([Result(1000, 0, 1), Result(0, 0, 0)], pose)
        self.assertEqual(grid[world_to_cell(0.0, 1.0)], OCCUPIED)
        self.assertEqual(grid[world_to_cell(0.0, 0.5)], FREE)
        self.assertEqual(grid[world_to_cell(0.0, 1.5)], UNKNOWN)
        next_grid = scan_grid([Result(1500, 0, 1)], pose)
        changed = difference(grid, next_grid)
        self.assertTrue(changed[world_to_cell(0.0, 1.0)])
        self.assertFalse(changed[world_to_cell(0.0, 1.5)])

    def test_clockwise_sensor_to_map_conversion(self):
        grid = scan_grid([Result(0, 1000, 1)], Pose())
        self.assertEqual(grid[world_to_cell(0.0, -1.0)], OCCUPIED)
        self.assertEqual(grid[world_to_cell(0.0, 1.0)], UNKNOWN)

    def test_route_respects_observed_space_and_clearance(self):
        grid = empty_grid()
        grid[100:115, 100:115] = FREE
        grid[107, 107] = OCCUPIED
        start, goal = (107, 101), (107, 113)
        allowed = travel_mask(grid, 0.20)
        self.assertFalse(allowed[107, 109])
        path = plan_path(allowed, start, goal)
        self.assertEqual((path[0], path[-1]), (start, goal))
        self.assertGreater(len(path), 13)
        self.assertTrue(all(allowed[cell] for cell in path))
        self.assertEqual(plan_path(allowed, start, (99, 105)), [])


if __name__ == "__main__":
    unittest.main()
