# 24 - $past

## Assertion Type
**Concurrent — Sampled Value Function ($past)**

## Description
`$past(expr, n)` returns the value of `expr` from `n` clock edges ago.
- `$past(data_in, 1)` = value of `data_in` 1 clock ago
- `$past(data_in, 2)` = value of `data_in` 2 clocks ago

The design implements: `data_out <= data_in` (1 clock delay) and
`data_delayed <= data_out` (2 clocks total from `data_in`).

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_past
```

## Key SVA Syntax
```systemverilog
data_out == $past(data_in, 1);
data_delayed == $past(data_in, 2);
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_past_one` | PROVED | Correct: data_out = data_in from 1 clock ago |
| `a_past_two` | PROVED | Correct: data_delayed = data_in from 2 clocks ago |
| `a_past_fail` | CEX | Expects data_out = $past(data_in, 2) — wrong depth |

## Fail Case Explanation
The fail assertion checks `data_out == $past(data_in, 2)`, expecting `data_out` to equal `data_in` from 2 clocks ago. But the design only delays by 1 clock (`data_out <= data_in`), so `data_out` equals `$past(data_in, 1)`, not `$past(data_in, 2)`. JasperGold will find a counterexample showing the mismatch.
