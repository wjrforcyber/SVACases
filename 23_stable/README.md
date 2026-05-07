# 23 - $stable

## Assertion Type
**Concurrent — Sampled Value Function ($stable)**

## Description
`$stable(expr)` checks that the expression has the same sampled value at the
current clock edge as at the previous clock edge. It returns true when the value
has NOT changed.

## Design
An internal register `data` holds or increments based on `oe_n`:
- `oe_n=1` (inactive): `data <= data` (held constant)
- `oe_n=0` (active): `data <= data + 1` (incrementing)

Output `rd_data` is a continuous assignment of `data`.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_stable
```

## Key SVA Syntax
```systemverilog
$rose(oe_n) |=> $stable(rd_data);
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_stable` | PROVED | After oe_n rises (0→1), data is held constant → $stable is true |
| `a_stable_fail` | CEX | After oe_n falls (1→0), data increments → $stable is false |

## Fail Case Explanation
The fail assertion uses `$fell(oe_n) |=> $stable(rd_data)`. When `oe_n` falls (1→0), the design starts incrementing `data`. One clock later, `data` has changed, so `$stable(rd_data)` is false. This demonstrates that `$stable` detects value changes between consecutive clock edges.
