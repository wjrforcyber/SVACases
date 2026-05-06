# 03 - Concurrent Assertion Basics

## Assertion Type
**Concurrent (sequence + property + assert property)**

## Description
Concurrent assertions are temporal — they evaluate over multiple clock edges.
They require the three-step pattern: sequence, property, assert property.

Key characteristics:
- Sampled at clock edges (not immediate)
- Uses `sequence`, `property`, `assert property` keywords
- Supports temporal operators: `##`, `|->`, `|=>`, etc.

## Design
The module generates `req` and `gnt` from `cStart`:
- `req = cStart` — combinational (same clock)
- `gnt` — 2-clock pipeline delay (cStart → gnt_d1 → gnt)

```
cStart ──→ [FF1: gnt_d1] ──→ [FF2: gnt] ──→
               +1 clk           +1 clk
                                    = +2 clk total
```

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_concurrent_basic
```

## Key SVA Syntax
```systemverilog
sequence sr1;
    req ##2 gnt;
endsequence

property pr1;
    @(posedge clk) disable iff (!rst)
    cStart |-> sr1;
endproperty

reqGnt: assert property (pr1);
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `reqGnt` | PROVED | Correct: cStart triggers req (same clock) then gnt (2 clocks later) |
| `reqGnt_fail` | CEX | Uses `##1` instead of `##2` — expects gnt 1 clock after req |

## Fail Case Explanation
The fail assertion uses `req ##1 gnt` (1 clock delay) instead of `req ##2 gnt` (2 clocks). Since `gnt` is produced by a 2-stage pipeline, it arrives at clock N+2, not N+1. JasperGold will find a counterexample: cStart=1 at clock N, gnt=0 at clock N+1 (gnt only becomes 1 at N+2).
