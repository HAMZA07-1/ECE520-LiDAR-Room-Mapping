"""C1 scan acquisition and the request/reply link to the Zybo ARM application."""
from binascii import crc_hqx
from enum import IntEnum
import math
from queue import Empty, Full, Queue
from struct import Struct, iter_unpack, pack, unpack
from threading import Event, Thread
from time import monotonic, sleep
from typing import NamedTuple, Optional

MIN_RANGE_MM = 100
MAX_RANGE_MM = 12_000
MAX_POINTS = 360
C1_START = bytes.fromhex("A5 20")
C1_STOP = bytes.fromhex("A5 25")
C1_DESCRIPTOR = bytes.fromhex("A5 5A 05 00 00 40 81")
REQUEST_SYNC = b"\xc1B"
RESPONSE_SYNC = b"\xc1V"
REQUEST_HEADER = Struct("<HHH")
RESPONSE_HEADER = Struct("<HHBI")
STATS_BODY = Struct("<6H2I2H")
REQUEST_GUIDANCE = 0x8000
GUIDANCE_AVAILABLE = 0x20
TURN_MARGIN_MM = 150
NO_RETURN = 0xFFFF
QUEUE_DEPTH = 16
FRONT, RIGHT, LEFT, REAR = range(4)


class Point(NamedTuple):
    angle_deg: int
    distance_mm: int


class Result(NamedTuple):
    x_mm: int
    y_mm: int
    flags: int


class SectorStats(NamedTuple):
    valid: int
    rejected: int
    front_mm: int
    right_mm: int
    left_mm: int
    rear_mm: int


class Direction(IntEnum):
    STOP = 0
    FORWARD = 1
    LEFT = 2
    RIGHT = 4


class GuidanceReason(IntEnum):
    CLEARANCE = 0
    TURN_HELD = 1
    FRONT_UNKNOWN = 2
    ALL_BLOCKED = 3


class Guidance(NamedTuple):
    direction: Direction
    reason: GuidanceReason


DRIVE_SYNC = b"\xc1D"
DRIVE_REPLY_SYNC = b"\xc1E"
DRIVE_REQUEST = Struct("<HBhh")
DRIVE_REPLY = Struct("<HBII")
DRIVE_BLOCK_ID = 0xD


class DriveState(NamedTuple):
    """Decoded drive_control counters and status register."""
    left_count: int
    right_count: int
    left_duty: int
    right_duty: int
    left_reverse: bool
    right_reverse: bool
    active: bool
    tripped: bool
    guidance: int
    auto: bool
    glitches: int

    @classmethod
    def decode(cls, counts, status):
        if status >> 28 != DRIVE_BLOCK_ID:
            raise RuntimeError(f"Drive status 0x{status:08X} has no drive block ID")
        return cls(
            counts & 0xFFFF, counts >> 16, status & 0xFF, (status >> 8) & 0xFF,
            bool(status & 1 << 16), bool(status & 1 << 17), bool(status & 1 << 18),
            bool(status & 1 << 19), (status >> 20) & 7, bool(status & 1 << 23),
            (status >> 24) & 0xF,
        )


def count_delta(new, old):
    """Signed difference of two 16-bit wrapping encoder counts."""
    return ((new - old + 0x8000) & 0xFFFF) - 0x8000


class ScanStats(NamedTuple):
    sectors: SectorStats
    work_cycles: int
    stall_cycles: int
    input_peak: int
    output_peak: int
    processing_us: int
    guidance: Optional[Guidance] = None


def open_serial(name, baud):
    try:
        import serial
    except ImportError as exc:
        raise RuntimeError("Install pyserial with: py -m pip install pyserial") from exc
    return serial.Serial(name, baudrate=baud, timeout=0.15, write_timeout=2)


def read_exact(port, length, deadline):
    data = bytearray()
    while len(data) < length and monotonic() < deadline:
        data.extend(port.read(length - len(data)))
    if len(data) != length:
        raise TimeoutError(f"{port.port}: received {len(data)} of {length} expected bytes")
    return bytes(data)


def find_sync(port, marker, deadline):
    previous = b""
    while monotonic() < deadline:
        current = port.read(1)
        if current:
            if previous + current == marker:
                return
            previous = current
    raise TimeoutError(f"{port.port}: no reply header. Check the COM port and baud rate.")


class C1Decoder:
    """Decode the standard 5-byte nodes documented by SLAMTEC."""
    def __init__(self):
        self.buffer = bytearray()
        self.scan = None
        self.skipped_bytes = 0

    def feed(self, data):
        self.buffer.extend(data)
        index = 0
        while index + 5 <= len(self.buffer):
            a, b, c, d, e = self.buffer[index:index + 5]
            angle_q6 = (c << 7) | (b >> 1)
            if (a & 3) not in (1, 2) or not (b & 1) or angle_q6 >= 360 * 64:
                self.skipped_bytes += 1
                self.scan = None
                index += 1
                continue
            if a & 1:
                full_scan = self.scan
                self.scan = []
                if full_scan:
                    yield full_scan
            if self.scan is not None:
                angle = ((angle_q6 + 32) // 64) % 360
                distance = ((d | (e << 8)) + 2) // 4
                self.scan.append(Point(angle, distance))
                if len(self.scan) > 2048:
                    self.scan = None
            index += 5
        del self.buffer[:index]


class C1:
    """Keep reading the sensor while the PC exchanges a scan with Zybo."""
    def __init__(self, port_name):
        self.port_name = port_name
        self.frames = Queue(maxsize=1)
        self.cancel = Event()
        self.discarded = 0
        self.decoder = C1Decoder()
        self.error = None

    def __enter__(self):
        self.port = open_serial(self.port_name, 460800)
        try:
            self.port.write(C1_STOP)
            sleep(0.15)
            self.port.reset_input_buffer()
            self.port.write(C1_START)
            deadline = monotonic() + 4.0
            find_sync(self.port, C1_DESCRIPTOR[:2], deadline)
            if read_exact(self.port, 5, deadline) != C1_DESCRIPTOR[2:]:
                raise RuntimeError("C1 did not acknowledge SLAMTEC standard scan mode")
        except Exception:
            self.stop()
            raise
        self.reader = Thread(target=self.receive, daemon=True)
        self.reader.start()
        return self

    def receive(self):
        try:
            last_scan = monotonic()
            while not self.cancel.is_set():
                data = self.port.read(max(1, min(self.port.in_waiting, 4096)))
                for frame in self.decoder.feed(data):
                    last_scan = monotonic()
                    try:
                        self.frames.put_nowait(frame)
                    except Full:
                        try:
                            self.frames.get_nowait()
                            self.discarded += 1
                        except Empty:
                            pass
                        self.frames.put_nowait(frame)
                if monotonic() - last_scan > 8.0:
                    raise TimeoutError("No complete C1 revolution received in 8 seconds")
        except Exception as exc:
            self.error = exc

    def read_scan(self):
        deadline = monotonic() + 10.0
        while monotonic() < deadline:
            if self.error is not None:
                raise self.error
            try:
                return self.frames.get(timeout=0.2)
            except Empty:
                pass
        raise TimeoutError(f"{self.port_name}: no complete C1 revolution")

    def stop(self):
        try:
            self.port.write(C1_STOP)
        except OSError:
            pass
        finally:
            self.port.close()

    def __exit__(self, *_):
        self.cancel.set()
        self.reader.join(timeout=2.0)
        self.stop()


def sector_for_angle(degree):
    if degree <= 30 or degree >= 330:
        return FRONT
    if degree <= 120:
        return RIGHT
    if degree >= 240:
        return LEFT
    return REAR


def reduce_scan(points, step=2):
    """Keep the nearest in-range return per angular bin within each sector."""
    chosen = {}
    for point in points:
        if not 0 <= point.angle_deg < 360:
            continue
        key = (point.angle_deg // step, sector_for_angle(point.angle_deg))
        previous = chosen.get(key)
        valid = MIN_RANGE_MM <= point.distance_mm <= MAX_RANGE_MM
        if previous is None or (
            valid and (
                not MIN_RANGE_MM <= previous.distance_mm <= MAX_RANGE_MM
                or point.distance_mm < previous.distance_mm
            )
        ):
            chosen[key] = point
    return sorted(chosen.values(), key=lambda point: point.angle_deg)


class Zybo:
    def __init__(self, port):
        self.port = port
        self.sequence = 0
        self.request_guidance = True

    def process(self, points, near_mm):
        if not 1 <= len(points) <= MAX_POINTS:
            raise ValueError(f"Expected 1 to {MAX_POINTS} measurements")
        if not MIN_RANGE_MM <= near_mm <= MAX_RANGE_MM:
            raise ValueError("Proximity threshold must be between 100 and 12000 mm")
        threshold_field = near_mm | REQUEST_GUIDANCE if self.request_guidance else near_mm
        count, status, processing_us, tail = self._exchange(points, threshold_field)
        if self.request_guidance and count == 0 and status == 1:
            # Earlier firmware consumes the original frame before rejecting its flagged threshold.
            self.request_guidance = False
            count, status, processing_us, tail = self._exchange(points, near_mm)
        error = status & 0b11
        if error:
            descriptions = {
                1: "invalid frame parameters", 2: "request CRC error",
                3: "PL command failed or timed out",
            }
            raise RuntimeError(f"Zybo reported {descriptions[error]}")
        if count != len(points):
            raise RuntimeError(f"Expected {len(points)} results, got {count}")

        guidance = None
        if status & GUIDANCE_AVAILABLE:
            try:
                guidance = Guidance(Direction((status >> 2) & 0b111), GuidanceReason(status >> 6))
            except ValueError as exc:
                raise RuntimeError(f"Zybo returned invalid guidance 0x{status:02X}") from exc
        elif status:
            raise RuntimeError(f"Zybo returned invalid response status 0x{status:02X}")

        fields = STATS_BODY.unpack_from(tail)
        stats = ScanStats(SectorStats(*fields[:6]), *fields[6:], processing_us, guidance)
        results = [Result(*entry) for entry in iter_unpack("<hhB", tail[STATS_BODY.size:])]
        return results, stats

    def drive(self, enable=False, auto=False, left=0, right=0,
              invert_left=False, invert_right=False):
        """Send one drive command. Call it at least every 0.5 s while armed:
        each packet is the heartbeat that keeps the FPGA watchdog from stopping the motors.

        Manual mode: left/right are signed duties -255..255 (negative = reverse).
        Auto mode: left is the cruise duty and right the pivot-turn duty, 0..255.
        """
        if not (-255 <= left <= 255 and -255 <= right <= 255):
            raise ValueError("Drive duties must be within -255..255")
        if auto and (left < 0 or right < 0):
            raise ValueError("Auto mode needs non-negative cruise and turn duties")
        flags = (enable << 0) | (auto << 1) | (invert_left << 2) | (invert_right << 3)
        self.sequence = (self.sequence + 1) & 0xFFFF
        body = DRIVE_REQUEST.pack(self.sequence, flags, left, right)
        self.port.write(DRIVE_SYNC + body + pack("<H", crc_hqx(body, 0xFFFF)))
        deadline = monotonic() + 1.0
        find_sync(self.port, DRIVE_REPLY_SYNC, deadline)
        reply = read_exact(self.port, DRIVE_REPLY.size + 2, deadline)
        if crc_hqx(reply[:-2], 0xFFFF) != unpack("<H", reply[-2:])[0]:
            raise RuntimeError("Zybo drive reply failed CRC check")
        sequence, status, counts, drive_status = DRIVE_REPLY.unpack(reply[:-2])
        if sequence != self.sequence:
            raise RuntimeError(f"Zybo drive reply {sequence}, expected {self.sequence}")
        if status == 3:
            raise RuntimeError("This bitstream has no drive stage. Load build_rover with finish_rover.tcl.")
        if status:
            raise RuntimeError({1: "Zybo rejected the drive values and disarmed",
                                2: "Zybo saw a drive CRC error"}.get(status, f"drive status {status}"))
        return DriveState.decode(counts, drive_status)

    def _exchange(self, points, threshold_field):
        self.sequence = (self.sequence + 1) & 0xFFFF
        body = REQUEST_HEADER.pack(len(points), self.sequence, threshold_field)
        body += b"".join(pack("<HH", *point) for point in points)
        self.port.write(REQUEST_SYNC + body + pack("<H", crc_hqx(body, 0xFFFF)))
        deadline = monotonic() + 3.0
        find_sync(self.port, RESPONSE_SYNC, deadline)
        header = read_exact(self.port, RESPONSE_HEADER.size, deadline)
        sequence, count, status, processing_us = RESPONSE_HEADER.unpack(header)
        if count > MAX_POINTS:
            raise RuntimeError(f"Invalid board response count {count}")
        stats_size = STATS_BODY.size if count else 0
        tail = read_exact(self.port, stats_size + 5 * count + 2, deadline)
        crc = unpack("<H", tail[-2:])[0]
        if crc_hqx(header + tail[:-2], 0xFFFF) != crc:
            raise RuntimeError("Zybo response failed CRC check")
        if sequence != self.sequence:
            raise RuntimeError(f"Zybo replied to frame {sequence}, expected {self.sequence}")
        return count, status, processing_us, tail[:-2]


def reference(point, near_mm):
    degree, distance = point
    if not 0 <= degree < 360 or not MIN_RANGE_MM <= distance <= MAX_RANGE_MM:
        return Result(0, 0, 0)
    angle = math.radians(degree)
    x = distance * round(16384 * math.cos(angle)) // 16384
    y = distance * round(16384 * math.sin(angle)) // 16384
    in_front = sector_for_angle(degree) == FRONT
    near = in_front and distance <= near_mm
    return Result(x, y, 1 | (2 if near else 0))


def verify_results(points, results, near_mm):
    if len(results) != len(points):
        raise RuntimeError("Reference comparison requires one result per input")
    for index, (point, actual) in enumerate(zip(points, results)):
        expected = reference(point, near_mm)
        if actual != expected:
            raise RuntimeError(f"Point {index} {point}: board returned {actual}, expected {expected}")


def reference_sectors(points):
    """Calculate expected sector minima from the original polar measurements."""
    minima = [NO_RETURN] * 4
    valid = 0
    for degree, distance in points:
        if 0 <= degree < 360 and MIN_RANGE_MM <= distance <= MAX_RANGE_MM:
            sector = sector_for_angle(degree)
            minima[sector] = min(minima[sector], distance)
            valid += 1
    return SectorStats(valid, len(points) - valid, *minima)


def reference_guidance(sectors, near_mm, previous=Direction.STOP):
    if sectors.front_mm == NO_RETURN:
        return Guidance(Direction.STOP, GuidanceReason.FRONT_UNKNOWN)
    if sectors.front_mm > near_mm:
        return Guidance(Direction.FORWARD, GuidanceReason.CLEARANCE)

    # Insert left first to break an initial tie in the same direction as the RTL.
    clear = {direction: distance for direction, distance in (
        (Direction.LEFT, sectors.left_mm), (Direction.RIGHT, sectors.right_mm),
    ) if near_mm < distance < NO_RETURN}
    if not clear:
        return Guidance(Direction.STOP, GuidanceReason.ALL_BLOCKED)
    best = max(clear, key=clear.get)
    if previous in clear:
        advantage = clear[best] - clear[previous]
        if advantage < TURN_MARGIN_MM:
            reason = GuidanceReason.TURN_HELD if advantage else GuidanceReason.CLEARANCE
            return Guidance(previous, reason)
    return Guidance(best, GuidanceReason.CLEARANCE)


def verify_statistics(points, stats):
    expected = reference_sectors(points)
    if stats.sectors != expected:
        raise RuntimeError(f"Board sector results {stats.sectors} differ from {expected}")
    if (stats.work_cycles < len(points)
            or not 1 <= stats.input_peak <= QUEUE_DEPTH
            or not 1 <= stats.output_peak <= QUEUE_DEPTH):
        raise RuntimeError(f"Board returned inconsistent pipeline counters {stats}")
