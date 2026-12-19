# 03 — Waypoint and Loiter Heading Guidance (Generic)

## Objective
Provide a small, readable example of converting planar position into a waypoint heading command and holding a circular loiter heading command.

## Assumptions
- Local Cartesian North-East coordinates in metres (x = North, y = East).
- Heading is measured clockwise from North, in radians.
- `direction = +1` for clockwise and `-1` for counter-clockwise loiter.
- This is guidance-command logic only. It does not model wind, aircraft dynamics, bank limits, path capture, or a certified navigation system.

## Run
```matlab
run_demo
```
