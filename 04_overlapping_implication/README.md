# 04 - Overlapping Implication (|->)

## Assertion Type
**Concurrent — Overlapping Implication**

## Description
The overlapping implication operator `|->` means:
"If the antecedent is true at clock N, the consequent must ALSO be true at clock N."

`valid |-> data_ready` reads as:
"When valid is sampled high at posedge clk, data_ready must be sampled high at the
SAME posedge clk."

## Design
The module generates `data_ready` combinationally from `valid`:
```
assign data_ready = valid;
```
Since `data_ready = valid` at the same clock, `valid |-> data_ready` always holds.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_overlapping_implication
```

## Key SVA Syntax
```systemverilog
valid |-> data_ready;  // same clock
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_overlap` | PROVED | Correct: data_ready = valid, so same-clock implication always holds |
| `a_overlap_fail` | CEX | Uses `\|=>` (next clock) — valid may be 0 at next clock, so data_ready=0 |

## Fail Case Explanation
The fail assertion uses `|=>` (next clock) instead of `|->` (same clock). Since `data_ready = valid` (combinational), at clock N+1 `data_ready` equals whatever `valid` is at N+1. If `valid` was 1 at clock N but 0 at clock N+1, then `data_ready=0` at N+1 — violating `valid |=> data_ready`. This demonstrates the difference: `|->` checks same clock, `|=>` checks next clock.
