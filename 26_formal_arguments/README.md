# 26 - Formal Arguments (Parameterized Properties)

## Assertion Type
**Concurrent — Formal Arguments**

## Description
Properties can have formal arguments, making them reusable with different signals.
The property `noChangeSig(refSig, StableSig)` checks that `StableSig` is stable
one clock after `refSig` rises. It is instantiated with different signal pairs.

## Design
Two independent 8-bit registers:
- `rd_reg`: holds when `oe_n=1`, increments when `oe_n=0` → `rd_data`
- `wr_reg`: holds when `we_n=1`, increments when `we_n=0` → `wr_data`

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_formal_arguments
```

## Key SVA Syntax
```systemverilog
property noChangeSig (refSig, StableSig);
    @(posedge clk) disable iff (!rst)
    $rose(refSig) |=> $stable(StableSig);
endproperty

CheckRd: assert property (noChangeSig(oe_n, rd_data));
CheckWr: assert property (noChangeSig(we_n, wr_data));
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `CheckRd` | PROVED | After oe_n rises, rd_data is held stable |
| `CheckWr` | PROVED | After we_n rises, wr_data is held stable |
| `CheckRd_fail` | CEX | After oe_n falls (active), rd_data changes → not stable |

## Fail Case Explanation
The fail property `changeWhenActive` uses `$fell(refSig) |=> $stable(StableSig)`. When `oe_n` falls (1→0), `rd_reg` starts incrementing. One clock later, `rd_data` has changed, so `$stable` is false. This demonstrates the reusability of parameterized properties — the same template works for both the correct and failing cases with different signal arguments.
