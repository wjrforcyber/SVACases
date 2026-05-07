# 22 - $rose and $fell

## Assertion Type
**Concurrent — Sampled Value Functions ($rose, $fell)**

## Description
- `$rose(sig)`: true when `sig` changed from 0 to 1 between the previous and current clock edge (rising edge detection)
- `$fell(sig)`: true when `sig` changed from 1 to 0 (falling edge detection)

These compare the sampled value at the current clock edge with the sampled value at the previous clock edge.

## Design
- `iack` rises exactly 1 clock after `intr` rises (edge detector: `iack = intr && !intr_d1`).
- `ldp_` falls exactly 1 clock after `frame_` rises, then returns high.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_rose_fell
```

## Key SVA Syntax
```systemverilog
$rose(intr) |=> $rose(iack);              // rising edge detection
$rose(frame_) |-> ##[1:2] $fell(ldp_);   // falling edge detection
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_rose` | PROVED | iack rises exactly 1 clock after intr rises |
| `a_fell` | PROVED | ldp_ falls within 1-2 clocks after frame_ rises |
| `a_rose_fail` | CEX | Uses `\|->` (same clock) instead of `\|=>` (next clock) |

## Fail Case Explanation
The fail assertion uses `|->` (same clock) instead of `|=>` (next clock): `$rose(intr) |-> $rose(iack)`. The design produces `iack` one clock after `intr`, not at the same clock, so the overlapping implication fails.
