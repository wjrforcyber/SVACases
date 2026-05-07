# 18 - intersect Operator

## Assertion Type
**Concurrent — intersect Sequence Operator**

## Description
`seq1 intersect seq2` means both sequences must start at the same time AND
complete at the **exact same** clock edge. This is stricter than `and`, which
allows different completion times.

## Design
A free-running 3-bit counter (0→7, repeating) drives outputs:

```
cnt:  0  1  2  3  4  5..
a:    _  1  _  _  _  _
b:    _  _  _  1  _  _
c:    _  1  _  _  _  _
d:    _  _  _  1  _  _
```

- s1: `sig_a ##2 sig_b` → 3 clocks (cnt=1 to cnt=3)
- s2: `sig_c ##2 sig_d` → 3 clocks (cnt=1 to cnt=3)
- Both have identical start (cnt=1) and end (cnt=3).

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_intersect_operator
```

## Key SVA Syntax
```systemverilog
(cnt == 3'd0) |=> s1 intersect s2;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_intersect` | PROVED | Both sequences are 3 clocks with same start/end — intersect satisfied |
| `a_intersect_fail` | CEX | s4 (`sig_c ##3 sig_d`) is 4 clocks vs s1's 3 clocks — different durations |

## Fail Case Explanation
The fail assertion intersects s1 (3 clocks) with s4 (`sig_c ##3 sig_d`, 4 clocks). Since `intersect` requires both sequences to finish at the same edge, different-length sequences can never satisfy it. `sig_d` is only at cnt=3 (not cnt=4), so s4 doesn't even match.
