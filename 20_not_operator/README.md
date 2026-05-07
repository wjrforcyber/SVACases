# 20 - not Operator

## Assertion Type
**Concurrent — not Property Operator**

## Description
The `not` operator negates a property — the assertion passes when the inner property FAILS. It is used to check that something does NOT happen. In this example, the state machine should not get stuck in the same state for 4 consecutive clocks (when not IDLE).

## Design
A 4-state FSM (`IDLE→S1→S2→S3→IDLE`) generates the `state` output. Since the state advances every clock cycle, it can never remain in the same value for 4 consecutive clocks.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_not_operator
```

## Key SVA Syntax
```systemverilog
not (state == $past(state) [*4]);
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_not_stuck` | PROVED | FSM always advances, so state cannot repeat for 4 clocks |
| `a_not_stuck_fail` | CEX | `not (state == S1)` fails because FSM visits S1 every 4 cycles |

## Fail Case Explanation
The fail assertion claims `state` never equals `S1` via `not (state == S1)`. Since the FSM cycles through all states including `S1`, this negation is falsified every time the machine enters `S1`.
