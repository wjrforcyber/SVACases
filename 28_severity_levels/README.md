# 28 - Severity Levels

## Assertion Type
**Concurrent — Severity Levels ($fatal, $error, $warning, $info)**

## Description
Assertions can use different severity levels in their action blocks:
- `$fatal(1, msg)` — most severe, terminates simulation on failure
- `$error(msg)` — default severity, reports error but continues
- `$warning(msg)` — non-critical warning
- `$info(msg)` — informational only

In JasperGold formal verification, `$fatal` and `$error` are both reported as assertion failures. `$warning` and `$info` do not affect proof results.

## Design
A 4-bit counter increments each clock and wraps back to 0 when it reaches 10. This guarantees `data` is always in the range [0:10].

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_severity_levels
```

## Key SVA Syntax
```systemverilog
a_fatal: assert property (p)
    $info("PASS");
else $fatal(1, "FATAL: data=%0d out of range!", data);

a_error: assert property (p)
    $info("PASS");
else $error("ERROR: data=%0d out of range", data);
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_fatal` | PROVED | data in [0:10] — counter wraps at 10, guaranteed by design |
| `a_error` | PROVED | Same property with `$error` severity |
| `a_warn` | PROVED | Same property with `$warning` severity |
| `a_info` | PROVED | Same property with `$info` only |
| `a_tight_range_fail` | CEX | Tighter range [0:5] — counter reaches 6-10, violating the bound |

## Fail Case Explanation
The fail assertion uses `data inside {[0:5]}` instead of `[0:10]`. Since the counter naturally reaches values 6 through 10 before wrapping, the tighter range is violated on every cycle where the count exceeds 5.
