"""Build an occupancy grid and plan paths through observed free cells."""
from dataclasses import dataclass
import heapq
import math

import numpy as np

CELL_M = 0.10
SIZE = 241
HALF_M = SIZE * CELL_M / 2
UNKNOWN, FREE, OCCUPIED = -1, 0, 1


@dataclass(frozen=True)
class Pose:
    x_m: float = 0.0
    y_m: float = 0.0
    yaw_deg: float = 0.0


def world_to_cell(x, y):
    return math.floor((y + HALF_M) / CELL_M), math.floor((x + HALF_M) / CELL_M)


def cell_to_world(row, col):
    return (col + 0.5) * CELL_M - HALF_M, (row + 0.5) * CELL_M - HALF_M


def inside(row, col):
    return 0 <= row < SIZE and 0 <= col < SIZE


def empty_grid():
    return np.full((SIZE, SIZE), UNKNOWN, dtype=np.int8)


def ray_cells(start, end):
    """Bresenham cells from the sensor to the return, including both ends."""
    y, x = start
    goal_y, goal_x = end
    dx = abs(goal_x - x)
    dy = -abs(goal_y - y)
    step_x = 1 if x < goal_x else -1
    step_y = 1 if y < goal_y else -1
    error = dx + dy
    while True:
        yield y, x
        if (y, x) == end:
            return
        double_error = 2 * error
        if double_error >= dy:
            error += dy
            x += step_x
        if double_error <= dx:
            error += dx
            y += step_y


def scan_grid(results, pose):
    origin = world_to_cell(pose.x_m, pose.y_m)
    if not inside(*origin):
        raise ValueError("The sensor position is outside the occupancy grid")
    angle = math.radians(pose.yaw_deg)
    c, s = math.cos(angle), math.sin(angle)
    grid = empty_grid()
    endpoints = []
    for point in results:
        if not (point.flags & 1):
            continue
        # The C1 angle increases clockwise. The map's Y axis is counterclockwise.
        x, y = point.x_mm / 1000, -point.y_mm / 1000
        target = world_to_cell(pose.x_m + c * x - s * y, pose.y_m + s * x + c * y)
        for row, col in ray_cells(origin, target):
            if not inside(row, col):
                break
            grid[row, col] = FREE
        if inside(*target):
            endpoints.append(target)
    for row, col in endpoints:
        grid[row, col] = OCCUPIED
    return grid


def merge_saved_views(combined, view):
    """Add a saved view. An occupied observation takes priority over free space."""
    combined[(combined == UNKNOWN) & (view == FREE)] = FREE
    combined[view == OCCUPIED] = OCCUPIED


def difference(previous, current):
    """Mark cells whose confirmed occupancy changed in both observations."""
    return (previous != UNKNOWN) & (current != UNKNOWN) & (previous != current)


def travel_mask(grid, clearance):
    free = grid == FREE
    if clearance <= 0:
        return free
    obstacle_row, obstacle_col = np.nonzero(grid == OCCUPIED)
    radius = math.ceil(clearance / CELL_M)
    for dy in range(-radius, radius + 1):
        for dx in range(-radius, radius + 1):
            if math.hypot(dx, dy) * CELL_M > clearance + 1e-9:
                continue
            rows, cols = obstacle_row + dy, obstacle_col + dx
            inside_grid = (rows >= 0) & (cols >= 0) & (rows < SIZE) & (cols < SIZE)
            free[rows[inside_grid], cols[inside_grid]] = False
    return free


def plan_path(free, start, goal):
    def heuristic(cell):
        return abs(goal[0] - cell[0]) + abs(goal[1] - cell[1])

    if not inside(*start) or not inside(*goal) or not free[start] or not free[goal]:
        return []
    parents = {}
    cost = {start: 0}
    queue = [(heuristic(start), 0, start)]
    while queue:
        _, current_cost, cell = heapq.heappop(queue)
        if current_cost != cost[cell]:
            continue
        if cell == goal:
            path = [goal]
            while path[-1] != start:
                path.append(parents[path[-1]])
            return path[::-1]
        y, x = cell
        for next_cell in ((y + 1, x), (y - 1, x), (y, x + 1), (y, x - 1)):
            new_cost = current_cost + 1
            if inside(*next_cell) and free[next_cell] and new_cost < cost.get(next_cell, math.inf):
                cost[next_cell] = new_cost
                parents[next_cell] = cell
                heapq.heappush(queue, (new_cost + heuristic(next_cell), new_cost, next_cell))
    return []
