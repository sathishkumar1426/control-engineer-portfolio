# 04 — Stateflow Autopilot Mode Management: Design Note

This folder documents a generic state-machine design approach aligned with the type of Stateflow mode-transition work described in my resume. It does not contain the CSIR-NAL Stateflow chart, Mode Selection Panel interface, or any employer model.

## Example state architecture

```mermaid
stateDiagram-v2
    [*] --> Standby
    Standby --> Waypoint: engage and inputs valid
    Waypoint --> Loiter: waypoint captured and loiter selected
    Loiter --> Waypoint: exit loiter requested
    Waypoint --> Standby: disengage / fault
    Loiter --> Standby: disengage / fault
```

## Design considerations
- Define one authoritative mode state; avoid independently fed-back mode signals that can disagree.
- Use explicit entry/exit conditions and deterministic transition priority.
- Add hysteresis or capture-radius logic where noisy threshold crossings could cause mode chattering.
- Define behavior for invalid navigation data, disengagement, and fault conditions.
- Verify each transition with nominal, boundary, and invalid-input test cases.

## Example verification matrix

| Initial mode | Event / condition | Expected mode | Verification evidence |
|---|---|---|---|
| Standby | Engage; inputs valid | Waypoint | Transition test |
| Waypoint | Waypoint capture and loiter selected | Loiter | Capture-boundary test |
| Loiter | Exit-loiter request | Waypoint | Command-priority test |
| Any active mode | Disengage | Standby | Disengagement test |
| Any active mode | Invalid critical input | Defined safe mode | Fault-injection test |

Actual transition requirements must come from the applicable system requirements and safety assessment.
