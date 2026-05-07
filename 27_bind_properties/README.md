# 27 - bind Properties

## Assertion Type
**Concurrent — bind (Separate Design and Assertions)**

## Description
The `bind` construct separates the design from assertions. Design engineers
write RTL, and DV engineers write assertions in separate `.sva` files, then
bind them together. This follows the official Cadence JasperGold pattern.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | Design module (`simple_counter`) + wrapper (`top_bind`) |
| `properties.sva` | Assertion module (`counter_props`) with properties |
| `bindings.sva` | Binds `counter_props` to `simple_counter` |
| `run.tcl` | JasperGold FPV script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_bind_properties
```

## Key SVA Syntax
```systemverilog
// In bindings.sva:
bind simple_counter counter_props u_props (
    .clk(clk), .rst(rst), .enable(enable),
    .count(count), .overflow(overflow)
);
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_no_overflow` | PROVED | Correct: overflow only when enable is high |
| `a_increments` | PROVED | Correct: counter increments when enabled and not at max |
| `a_decrements_fail` | CEX | Wrong direction: expects counter to decrement |

## Fail Case Explanation
The fail assertion checks that the counter **decrements** when enabled: `count == $past(count) - 4'd1`. But the design increments: `cnt <= cnt + 4'd1`. The counter goes UP, not DOWN. JasperGold will find a counterexample showing the counter increasing instead of decreasing.
