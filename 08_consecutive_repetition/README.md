# 08 - Consecutive Repetition ([*m])

## Assertion Type
**Concurrent — Consecutive Repetition Operator**

## Description
The consecutive repetition operator `[*m]` requires a signal to be true for
exactly m consecutive clock edges. The design implements a counter that keeps
`busy` high for ~4 consecutive clocks after `start`.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_consecutive_repetition
```

## Key SVA Syntax
```systemverilog
busy [*3] ##1 done;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_consecutive` | PROVED | Correct: busy stays high for ~4 clocks, [*3] is satisfied |
| `a_consecutive_fail` | CEX | Requires `busy [*5]` — busy only lasts ~4 clocks |

## Fail Case Explanation
The fail assertion requires `busy [*5]` (5 consecutive clocks), but the design only keeps `busy` high for approximately 4 clocks (count reaches 4). Since `busy` goes low before 5 consecutive clocks, the repetition requirement cannot be met. JasperGold will find a counterexample.
