# 11 - Non-Consecutive Repetition Range ([=m:n])

## Assertion Type
**Concurrent — Non-Consecutive Repetition Range Operator**

## Description
The non-consecutive repetition range operator `[=m:n]` requires a signal to be
true between m and n times (non-consecutively). Other values may appear between
occurrences.

## Design
A one-shot 4-bit counter (0→15, then stops) drives outputs combinationally:

```
cnt:  0  1  2  3  4  5  6..15
A:    _  1  _  1  _  _  _
D:    _  _  _  _  _  1  _
```

`rd_ack` pulses at cnt=1 and cnt=3 (2 non-consecutive times), then `rd_done` at cnt=5.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_non_consecutive_repetition_range
```

## Key SVA Syntax
```systemverilog
(cnt == 4'd0) |-> rd_ack [=2:4] ##1 rd_done;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_non_consec_range` | PROVED | `[=2:4]` matches 2 non-consecutive rd_ack pulses, then rd_done |
| `a_non_consec_range_fail` | CEX | Uses `[*2]` (consecutive) — rd_ack is non-consecutive, so `[*2]` never matches |

## Fail Case Explanation
The fail assertion uses `[*2]` (consecutive repetition) instead of `[=2:4]` (non-consecutive). `rd_ack[*2]` requires 2 **consecutive** clocks of `rd_ack=1`, but `rd_ack` only appears at cnt=1 and cnt=3 with a gap at cnt=2. Since `rd_ack` is never high for 2 consecutive clocks, the sequence `rd_ack[*2]` cannot match, producing a counterexample.
