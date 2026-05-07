# 29 - Default Clocking Block

## Assertion Type
**Concurrent — Default Clocking**

## Description
A `default clocking` block declares the clock for all properties in the module. This avoids repeating `@(posedge clk)` in every property declaration. Properties automatically inherit the default clocking event.

## Design
A 2-stage pipeline generates `gnt` from `req`: `d1 <= req` on clock 1, `gnt <= d1` on clock 2, so `gnt` arrives exactly 2 clocks after `req`. An internal signal `valid_int` is tied combinationally to `req`.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_default_clocking
```

## Key SVA Syntax
```systemverilog
default clocking main_clk @(posedge clk);
endclocking

// No @(posedge clk) needed — inherits from default clocking
property check_req_gnt;
    disable iff (!rst)
    req |-> ##[1:3] gnt;
endproperty
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `reqGntP` | PROVED | gnt arrives at 2 clocks, within the ##[1:3] window |
| `validP` | PROVED | valid_int equals req, so req is always true when valid_int is asserted |
| `reqGntP_fail` | CEX | Expects gnt within 1 clock (##1), but pipeline delay is 2 clocks |

## Fail Case Explanation
The fail assertion requires `gnt` to arrive within 1 clock of `req` (`##1`), but the 2-stage pipeline produces `gnt` at exactly 2 clocks. The response is too late for the tighter `##1` bound.
