# 14 - throughout Operator

## Assertion Type
**Concurrent — throughout Operator**

## Description
The `throughout` operator requires an expression to remain true for the entire
duration of a sequence. `expr throughout seq` checks that `expr` holds at every
clock where `seq` is being evaluated.

## Design
A free-running 3-bit counter (0→7, repeating) drives outputs:

```
cnt:    0  1  2  3  4..
data:   _  1  1  _  _
end:    _  _  _  1  _
enable: _  1  1  1  _
```

`burst_data` high at cnt=1,2; `burst_end` at cnt=3; `enable` HIGH throughout cnt=1–3.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_throughout_example
```

## Key SVA Syntax
```systemverilog
(cnt == 3'd0) |=> enable throughout burst_cycle;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_throughout` | PROVED | enable is HIGH at every clock of burst_data[*2] ##1 burst_end |
| `a_throughout_fail` | CEX | Expects `!enable` throughout — but enable is HIGH during burst |

## Fail Case Explanation
The fail assertion expects `!enable` (enable LOW) throughout the burst cycle, but the design holds `enable` HIGH for the entire burst duration (cnt=1–3). The opposite polarity produces a counterexample at the first clock of the burst.
