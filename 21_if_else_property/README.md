# 21 - if-else in Property

## Assertion Type
**Concurrent — Conditional Property**

## Description
The `if-else` operator in properties allows different consequent checks based on
a condition. `if (cond) prop1 else prop2` evaluates prop1 when cond is true and
prop2 when cond is false.

## Design
Combinational logic selects the result based on `mode`:

```systemverilog
assign result_a = trigger & mode;
assign result_b = trigger & ~mode;
```

- When `trigger=1` and `mode=1`: `result_a=1`, `result_b=0`
- When `trigger=1` and `mode=0`: `result_a=0`, `result_b=1`

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_if_else_property
```

## Key SVA Syntax
```systemverilog
trigger |-> (if (mode) result_a else result_b);
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_cond` | PROVED | Correct branches: mode=1→result_a, mode=0→result_b |
| `a_cond_fail` | CEX | Swapped branches: mode=1 checks result_b (=0) |

## Fail Case Explanation
The fail assertion swaps the if-else branches: when `mode=1` it checks `result_b` (which is 0), and when `mode=0` it checks `result_a` (which is 0). JasperGold finds a counterexample by setting `trigger=1` and `mode=1`, where `result_b=0` violates the assertion.
