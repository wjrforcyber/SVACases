# 15 - within Operator

## Assertion Type
**Concurrent — within Operator**

## Description
The `within` operator requires seq1 to start and complete entirely within the
duration of seq2. `seq1 within seq2` means seq2 starts first (or same time) and
ends last (or same time), with seq1 fitting completely inside.

## Design
A free-running 3-bit counter (0→7, repeating) drives outputs:

```
cnt:  0  1  2  3  4  5..
R:    _  1  _  _  _  _
A:    _  _  _  1  _  _
F:    _  _  _  _  _  1
```

`req` at cnt=1, `ack` at cnt=3, `frame_end` at cnt=5.
- `req_ack` (req ##2 ack): spans cnt=1 to cnt=3
- `frame_window` (1 ##4 frame_end): spans cnt=1 to cnt=5

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_within_example
```

## Key SVA Syntax
```systemverilog
(cnt == 3'd0) |=> req_ack within frame_window;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_within` | PROVED | req_ack (cnt=1–3) fits within frame_window (cnt=1–5) |
| `a_within_fail` | CEX | Reversed: frame_window (cnt=1–5) cannot fit within req_ack (cnt=1–3) |

## Fail Case Explanation
The fail assertion reverses the operands: `frame_window within req_ack`. The frame window (5 clocks) is longer than the req_ack transaction (3 clocks), so the longer sequence cannot fit inside the shorter one. JasperGold finds a counterexample.
