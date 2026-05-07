# 09 - Consecutive Repetition Range ([*m:n])

## Assertion Type
**Concurrent — Consecutive Repetition Range Operator**

## Description
The consecutive repetition range operator `[*m:n]` requires a signal to be true
for m to n consecutive clock edges. The qualifying event after the range
determines when the match actually occurs.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_consecutive_repetition_range
```

## Key SVA Syntax
```systemverilog
busy [*2:5] ##1 done;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_cons_range` | PROVED | Correct: busy stays high for ~3 clocks, within [2:5] range |
| `a_cons_range_fail` | CEX | Requires `busy [*6:8]` — busy only lasts ~3 clocks |

## Fail Case Explanation
The fail assertion requires `busy [*6:8]` (6 to 8 consecutive clocks), but the design's counter only keeps `busy` high for about 3 clocks. The minimum requirement of 6 consecutive clocks is never met. JasperGold will find a counterexample.
