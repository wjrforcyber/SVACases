# 07 - Range Clock Delay (##[m:n])

## Assertion Type
**Concurrent — Range Delay Operator**

## Description
The range delay operator `##[m:n]` waits between m and n clock edges for the
next expression. First match wins — the property passes at the first occurrence
within the range.

## Design
The module generates `ack` from `req` via a 3-stage pipeline:

```
req ──→ [FF: d1] ──→ [FF: d2] ──→ [FF: ack] ──→
              +1 clk         +1 clk        +1 clk
                                            = 3 clk total
```

`ack` arrives exactly 3 clocks after `req` rises.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_range_delay
```

## Key SVA Syntax
```systemverilog
$rose(req) |-> ##[1:5] ack;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_range_delay` | PROVED | ack arrives at clock 3, within ##[1:5] range |
| `a_range_delay_fail` | CEX | ack at clock 3 is outside ##[1:2] range |

## Fail Case Explanation
The fail assertion uses `##[1:2]` instead of `##[1:5]`. Since `ack` arrives at clock 3 (outside the 1-2 range), JasperGold finds a counterexample: req rises at clock N, but ack=0 at N+1 and N+2 (ack only becomes 1 at N+3). This demonstrates how the range bounds affect whether an assertion passes.
