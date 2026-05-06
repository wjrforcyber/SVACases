# 05 - Non-Overlapping Implication (|=>)

## Assertion Type
**Concurrent — Non-Overlapping Implication**

## Description
The non-overlapping implication operator `|=>` means:
"If the antecedent is true at clock N, the consequent must start at clock N+1."

`req |=> ack` reads as:
"When req is sampled high at posedge clk, ack must be sampled high at the
NEXT posedge clk."

Equivalence: `req |=> ack` is the same as `req |-> ##1 ack`

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_non_overlapping_implication
```

## Key SVA Syntax
```systemverilog
req |=> ack;  // next clock
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_non_overlap` | PROVED | Correct: ack <= req guarantees ack follows req by 1 clock |
| `a_non_overlap_fail` | CEX | Uses `\|->` (same clock) instead of `\|=>` (next clock) |

## Fail Case Explanation
The fail assertion uses `|->` (same clock) instead of `|=>` (next clock). Since `ack` is a registered output (`ack <= req`), it always lags `req` by one clock. At the same clock edge where `req` rises, `ack` is still 0 — so `req |-> ack` fails. This demonstrates why you must use `|=>` for registered signals.
