# 10 - Non-Consecutive Repetition ([=m])

## Assertion Type
**Concurrent — Non-Consecutive Repetition Operator**

## Description
The non-consecutive repetition operator `[=m]` requires a signal to be true
exactly m times, but NOT necessarily on consecutive clock edges. Other values
may appear between the occurrences.

## Design
A free-running 3-bit counter (0→7, repeating) drives outputs combinationally:

```
cnt:  0  1  2  3  4  5  6  7
V:    _  1  _  1  _  1  _  _
D:    _  _  _  _  _  _  _  1
```

`data_valid` pulses at cnt=1,3,5 (3 non-consecutive times), then `data_done` at cnt=7.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_non_consecutive_repetition
```

## Key SVA Syntax
```systemverilog
(cnt == 3'd0) |-> data_valid [=3] ##1 data_done;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_non_consec` | PROVED | `[=3]` matches 3 non-consecutive data_valid pulses, then data_done |
| `a_non_consec_fail` | CEX | `[=1]` expects only 1 occurrence, but 2 more follow before data_done |

## Fail Case Explanation
The fail assertion uses `[=1]` which matches at the first `data_valid` (cnt=1), then the trailing `!data_valid[*0:$]` can only extend to cnt=2 before `data_valid` appears again at cnt=3. The `##1 data_done` then checks cnt=3 where `data_done=0`. No match is possible — `data_done` only arrives at cnt=7, well after additional `data_valid` pulses intervene.
