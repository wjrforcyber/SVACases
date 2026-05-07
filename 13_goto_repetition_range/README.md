# 13 - GoTo Repetition Range ([->m:n])

## Assertion Type
**Concurrent — GoTo Repetition Range Operator**

## Description
The goto repetition range operator `[->m:n]` is like `[=m:n]` but the endpoint
is exactly at the last matched occurrence (no trailing gap). The match succeeds
when the goto count falls within the range [m, n].

## Design
A one-shot 4-bit counter (0→15, then stops) drives outputs:

```
cnt:  0  1  2  3  4  5  6  7..15
V:    _  1  _  1  _  1  _  _
D:    _  _  _  _  _  _  1  _
```

`data_valid` at cnt=1,3,5 (3 goto occurrences), `data_done` at cnt=6 (1 clock after the 3rd).

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_goto_repetition_range
```

## Key SVA Syntax
```systemverilog
(cnt == 4'd0) |-> data_valid [->2:4] ##1 data_done;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_goto_range` | PROVED | `[->2:4]` matches 3 occurrences (in range), `##1 data_done(6)=1` |
| `a_goto_range_fail` | CEX | Uses `[*3]` (consecutive) — data_valid is non-consecutive, `[*3]` never matches |

## Fail Case Explanation
The fail assertion uses `[*3]` (consecutive repetition) instead of `[->2:4]` (goto range). `data_valid[*3]` requires 3 **consecutive** clocks of `data_valid=1`, but `data_valid` only appears at cnt=1,3,5 with gaps between. Since `data_valid` is never high for 3 consecutive clocks, the sequence cannot match.
