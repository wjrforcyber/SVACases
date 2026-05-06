# 02 - Deferred Immediate Assertion

## Assertion Type
**Deferred Immediate (assert final)**

## Description
Deferred immediate assertions use `assert final` to delay evaluation until the
end of the simulation time step, when all values have settled. This filters
glitches that would trigger false failures in plain immediate assertions.

Key characteristics:
- Uses `assert final` keyword
- Glitch-free (waits for values to settle)
- Can appear as a module-level item (no procedural block needed)

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_deferred_immediate
```

## Key SVA Syntax
```systemverilog
check_inv: assert final (not_a != a);
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `check_inv` | PROVED | Correct: not_a = !a, so not_a != a always holds |
| `check_inv_fail` | CEX | Expects not_a == a — impossible since not_a = !a |

## Fail Case Explanation
The fail assertion checks `not_a == a`, but since `not_a = !a`, these can never be equal. If a=0 then not_a=1, and vice versa. JasperGold will find a counterexample for every possible value of a.
