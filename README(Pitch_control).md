# 02 — Pitch-Attitude Feedback: Generic Control Demonstration

## Objective
Show the structure of a simple attitude feedback loop and how to inspect its closed-loop response. This is a generic second-order plant, not an aircraft pitch model and not a reproduction of professional project work.

## Model
The illustrative plant is `G(s) = wn^2 / (s^2 + 2*zeta*wn*s)`. A proportional-derivative controller is used as a teaching example. Gains are selected for this generic plant and must not be reused as flight-control gains.

## Run
```matlab
run_demo
```

Requires Control System Toolbox for `tf`, `feedback`, and `step`.
