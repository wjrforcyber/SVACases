# 01 - Immediate Assertion

## Assertion Type
**Immediate (assert)**

## Description
Immediate assertions evaluate a combinatorial expression immediately when
encountered in procedural code. They work like an `if` condition.

Key characteristics:
- No `property` keyword
- Evaluates immediately (not at clock edge sampling)
- Glitch-prone (values may not have settled)
- Can only appear inside procedural blocks (`always`, `initial`)

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
# Launch JasperGold with the FPV app
jg -fpv run.tcl -proj ~/jgproject_immediate_assertion

# Or interactively in JasperGold shell:
#   jg -fpv
#   then: source run.tcl
```

## Key SVA Syntax
```systemverilog
check_ab_y: assert (a && b -> y == 1'b1);
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `check_ab_y` | PROVED | Correct: when a=1 and b=1, y must be 1 (since y = a & b) |
| `check_ab_y_fail` | CEX | Expects y=0 when a=1 and b=1 — impossible since y = a & b = 1 |

## Fail Case Explanation
The fail assertion checks `a && b -> y == 1'b0`, expecting the output to be 0 when both inputs are 1. This contradicts the design logic `y = a & b`, which produces y=1 when both inputs are 1. JasperGold will find a counterexample immediately.
