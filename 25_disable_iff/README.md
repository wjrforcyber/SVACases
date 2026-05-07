# 25 - disable iff

## Assertion Type
**Concurrent — disable iff Operator**

## Description
`disable iff (condition)` disables the assertion when the condition is true.
It is typically used to suppress false failures during reset. When the
condition is true, the assertion is discarded (not evaluated, not reported).

The design implements: `ack <= req` (registered output).

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_disable_iff
```

## Key SVA Syntax
```systemverilog
@(posedge clk) disable iff (!rst)
    req |=> ack;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_disable` | PROVED | Correct: ack follows req by 1 clock, disabled during reset |
| `a_disable_fail` | CEX | Uses `\|->` (same clock) instead of `\|=>` (next clock) |

## Fail Case Explanation
The fail assertion uses `|->` (same clock) instead of `|=>` (next clock). Since `ack` is registered (`ack <= req`), it always lags `req` by one clock. At the same clock edge where `req` is high, `ack` is still 0 (hasn't been updated yet). The correct operator for registered signals is `|=>`.
