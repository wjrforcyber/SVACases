# 06 - Fixed Clock Delay (##m)

## Assertion Type
**Concurrent — Fixed Delay Operator**

## Description
The fixed delay operator `##m` waits exactly m clock edges before checking the
next expression. The counter always increments by 1 each clock, so after m
clocks it has increased by m.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_fixed_delay
```

## Key SVA Syntax
```systemverilog
trigger |-> ##3 (counter == $past(counter, 3) + 4'd3);
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_fixed_delay` | PROVED | Correct: 3 clocks later, counter = trigger_value + 3 |
| `a_fixed_delay_fail` | CEX | Uses `##2` but expects +3 — only gets +2 in 2 clocks |

## Fail Case Explanation
The fail assertion uses `##2` (2 clock delay) but expects `counter == $past(counter, 2) + 4'd3`. Since the counter increments by 1 per clock, after only 2 clocks it increases by 2, not 3. JasperGold will find a counterexample showing the mismatch.
