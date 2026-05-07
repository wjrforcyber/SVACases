# 17 - or Operator

## Assertion Type
**Concurrent — or Sequence Operator**

## Description
The `or` operator passes when either sequence matches. It completes when the
FIRST (shorter) sequence finishes. In this example, after a request, either
`ack` arrives within 5 clocks, or `timeout` occurs at clock 6.

## Design
A pipeline of two flip-flops delays `req` by 3 clocks to produce `ack`. The
`timeout` output is always 0 since ack always arrives. The `or` assertion passes
because `ack_received` (##[1:5] ack) always matches before `timeout_occurred`
(##6 timeout) could.

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_or_operator
```

## Key SVA Syntax
```systemverilog
ack_received or timeout_occurred;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_or` | PROVED | ack always arrives within 5 clocks, satisfying the ack branch of `or` |
| `a_or_fail` | CEX | Requires ack at exactly ##1, but design delivers it at ##3 |

## Fail Case Explanation
The fail assertion requires `ack` to arrive exactly 1 clock after `req` (##1), but the 2-stage pipeline always produces `ack` 3 clocks later. The timing mismatch yields a counterexample.
