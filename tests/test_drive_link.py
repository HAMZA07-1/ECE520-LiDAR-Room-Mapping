"""Run the real main.c (built with stub Xilinx headers) behind the Python Zybo link."""
import os
from pathlib import Path
import select
import subprocess
import sys
from binascii import crc_hqx
from struct import pack
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from lidar_serial import (DRIVE_REQUEST, DRIVE_SYNC, DriveState, Zybo,  # noqa: E402
                          count_delta)


class ProcessPort:
    port = "harness"

    def __init__(self, executable):
        self.proc = subprocess.Popen([str(HERE / executable)], stdin=subprocess.PIPE,
                                     stdout=subprocess.PIPE, stderr=subprocess.PIPE)

    def reset_input_buffer(self):
        pass

    def write(self, data):
        self.proc.stdin.write(data)
        self.proc.stdin.flush()

    def read(self, n):
        ready, _, _ = select.select([self.proc.stdout], [], [], 0.2)
        return os.read(self.proc.stdout.fileno(), n) if ready else b""

    def close(self):
        if self.proc.stdin.closed:
            return self.log
        self.proc.stdin.close()
        self.proc.wait(timeout=5)
        self.log = self.proc.stderr.read().decode()
        return self.log


class DriveLinkTest(unittest.TestCase):
    def setUp(self):
        self.port = ProcessPort("fw_drive")
        self.board = Zybo(self.port)

    def tearDown(self):
        self.port.close()

    def words(self):
        log = self.port.close()
        return [int(line.split()[1], 16) for line in log.splitlines() if line.startswith("DRIVE_WORD")]

    def test_manual_auto_and_heartbeat(self):
        state = self.board.drive(True, False, 120, -45, invert_right=True)
        self.assertTrue(state.active)
        self.assertEqual((state.left_duty, state.right_duty), (120, 45))
        self.assertEqual((state.left_reverse, state.right_reverse), (False, True))
        self.assertEqual(count_delta(state.left_count, 0), 7)
        self.assertEqual(count_delta(state.right_count, 0), -2)
        state = self.board.drive(True, True, 70, 80)
        self.assertTrue(state.auto)
        self.board.drive(False)
        words = self.words()
        # boot disarm, then three commands
        self.assertEqual(words[0], 0)
        self.assertEqual(words[1] & 0x7FFFFFFF, 120 | 45 << 8 | 1 << 17 | 1 << 18 | 1 << 21)
        self.assertEqual(words[2] & 0x7FFFFFFF, 70 | 80 << 8 | 1 << 18 | 1 << 19)
        self.assertEqual(words[3] & 0x7FFFFFFF, 0)
        heartbeats = [w >> 31 for w in words[1:]]
        self.assertEqual(heartbeats, [1, 0, 1], "every packet must toggle the heartbeat")

    def raw(self, flags, left, right, corrupt=False):
        self.board.sequence += 1
        body = DRIVE_REQUEST.pack(self.board.sequence, flags, left, right)
        crc = crc_hqx(body, 0xFFFF) ^ (1 if corrupt else 0)
        self.port.write(DRIVE_SYNC + body + pack("<H", crc))

    def test_firmware_rejects_bad_values_and_crc(self):
        from lidar_serial import DRIVE_REPLY, DRIVE_REPLY_SYNC, find_sync, read_exact
        from time import monotonic
        for flags, left, right, corrupt, expected in (
            (0x03, -10, 50, False, 1),      # auto with negative cruise
            (0x01, 300, 0, False, 1),       # duty beyond 255
            (0x10, 0, 0, False, 1),         # unknown flag bit
            (0x01, 10, 10, True, 2),        # CRC error
        ):
            self.raw(flags, left, right, corrupt)
            deadline = monotonic() + 2
            find_sync(self.port, DRIVE_REPLY_SYNC, deadline)
            reply = read_exact(self.port, DRIVE_REPLY.size + 2, deadline)
            self.assertEqual(reply[2], expected, (flags, left, right, corrupt))
        # Rejected values must have disarmed the drive word.
        state = self.board.drive(False)
        self.assertFalse(state.active)

    def test_client_validation(self):
        with self.assertRaises(ValueError):
            self.board.drive(True, False, 256, 0)
        with self.assertRaises(ValueError):
            self.board.drive(True, True, -1, 50)


class NoDriveBitstreamTest(unittest.TestCase):
    def test_old_bitstream_reports_missing_drive(self):
        port = ProcessPort("fw_nodrive")
        try:
            with self.assertRaisesRegex(RuntimeError, "no drive stage"):
                Zybo(port).drive(False)
        finally:
            port.close()


class DecodeTest(unittest.TestCase):
    def test_decode_and_wrap(self):
        state = DriveState.decode(0xFFFE0007, 0xD3A35A64)
        self.assertEqual((state.left_duty, state.right_duty), (0x64, 0x5A))
        self.assertTrue(state.left_reverse and state.right_reverse and not state.active)
        self.assertTrue(state.auto)
        self.assertEqual(state.guidance, 2)
        self.assertEqual(state.glitches, 3)
        self.assertEqual(count_delta(2, 65530), 8)
        self.assertEqual(count_delta(65530, 2), -8)
        with self.assertRaises(RuntimeError):
            DriveState.decode(0, 0x00000000)


if __name__ == "__main__":
    unittest.main()


class ScanDispatchTest(unittest.TestCase):
    def test_scan_packets_still_reach_the_scan_path(self):
        # The stub PL never acknowledges, so a scan must come back as "PL command failed".
        from lidar_serial import Point
        port = ProcessPort("fw_drive")
        try:
            with self.assertRaisesRegex(RuntimeError, "PL command failed"):
                Zybo(port).process([Point(0, 500)], 700)
        finally:
            port.close()


class MotorTestSmoke(unittest.TestCase):
    def test_motor_test_runs_and_disarms(self):
        import builtins
        import contextlib
        import io
        import lidar_demo
        port = ProcessPort("fw_drive")
        answers = iter(["", "y", "n"])
        original_input, original_open = builtins.input, lidar_demo.open_serial
        builtins.input = lambda *_: next(answers)
        lidar_demo.open_serial = lambda *_: contextlib.nullcontext(port)
        out = io.StringIO()
        try:
            args = type("A", (), dict(zybo="X", duty=60, seconds=0.2,
                                      invert_left=False, invert_right=False))()
            with contextlib.redirect_stdout(out):
                lidar_demo.motor_test(args)
        finally:
            builtins.input, lidar_demo.open_serial = original_input, original_open
            log = port.close()
        text = out.getvalue()
        self.assertIn("Right motor runs backwards: add --invert-right", text)
        words = [int(l.split()[1], 16) for l in log.splitlines() if l.startswith("DRIVE_WORD")]
        self.assertEqual(words[-1] & 0x7FFFFFFF, 0, "motor-test must end disarmed")
        self.assertTrue(any(w & 0x7FFFFFFF == (60 | 1 << 18) for w in words), "left forward command")
        self.assertTrue(any(w & 0x7FFFFFFF == (60 << 8 | 1 << 17 | 1 << 18) for w in words),
                        "right reverse command")
