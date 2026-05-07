# 12 - GoTo Repetition ([->m])

## Assertion Type
**Concurrent — GoTo Repetition Operator**

## Description
The goto repetition operator `[->m]` is like `[=m]` (non-consecutive) but the
endpoint is exactly at the m-th occurrence (no trailing gap). It means "go to
the m-th occurrence and immediately check what follows."

Key difference from `[=m]`: `[=m]` adds a trailing `!expr[*0:$]` after the last
occurrence, while `[->m]` does not — the endpoint is the last occurrence itself.

## Design
A one-shot 4-bit counter (0→15, then stops) drives outputs:

```
cnt:  0  1  2  3  4  5..15
V:    _  1  _  1  _  _
D:    _  _  _  _  1  _
```

`data_valid` at cnt=1 and cnt=3 (2 goto occurrences), `data_done` at cnt=4 (exactly 1 clock after the 2nd occurrence).

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_goto_repetition
```

## Key SVA Syntax
```systemverilog
(cnt == 4'd0) |-> data_valid [->2] ##1 data_done;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_goto` | PROVED | `[->2]` ends at 2nd data_valid (cnt=3), `##1 data_done(4)=1` |
| `a_goto_fail` | CEX | Expects `!data_done` after `[->2]`, but data_done is 1 at cnt=4 |

## Fail Case Explanation
The fail assertion checks `data_valid [->2] ##1 !data_done`. After the 2nd goto match at cnt=3, `##1` goes to cnt=4 where `data_done=1`, so `!data_done(4)=0`. The assertion fails because `data_done` arrives exactly when it should — demonstrating that `[->2]` correctly anchors at the last occurrence.
