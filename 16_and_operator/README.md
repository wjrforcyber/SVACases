# 16 - and Operator

## Assertion Type
**Concurrent — and Sequence Operator**

## Description
The `and` operator requires both sequences to start at the same time and both
must eventually match. The combined sequence completes when the LONGER sequence
finishes.

## Design
A free-running 3-bit counter (0→7, repeating) drives outputs:

```
cnt:  0  1  2  3  4  5..
a:    _  1  _  _  _  _
b:    _  _  _  1  _  _
c:    _  1  _  _  _  _
d:    _  _  _  _  1  _
```

- s1: `sig_a ##2 sig_b` → 3 clocks (cnt=1 to cnt=3)
- s2: `sig_c ##3 sig_d` → 4 clocks (cnt=1 to cnt=4)

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_and_operator
```

## Key SVA Syntax
```systemverilog
(cnt == 3'd0) |=> s1 and s2;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_and` | PROVED | Both sequences start at cnt=1, both complete (different lengths OK for `and`) |
| `a_and_fail` | CEX | Uses `intersect` — s1 is 3 clocks, s2 is 4 clocks; different lengths cannot intersect |

## Fail Case Explanation
The fail assertion uses `intersect` instead of `and`. `intersect` requires both sequences to complete at the **exact same** clock edge. Since s1 ends at cnt=3 (3 clocks) and s2 ends at cnt=4 (4 clocks), their endpoints differ and `intersect` fails.
