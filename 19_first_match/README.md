# 19 - first_match Operator

## Assertion Type
**Concurrent — first_match Operator**

## Description
`first_match(seq)` considers only the first successful match of a sequence that
may have multiple matching threads (e.g., `##[1:5]`). Without `first_match`,
every matching thread creates a separate obligation, which can cause failures.

## Design
A free-running 3-bit counter (0→7, repeating) drives outputs:

```
cnt:  0  1  2  3  4  5  6  7
a:    _  1  _  _  _  _  _  _
b:    _  _  1  _  1  _  _  _
c:    _  _  _  1  _  _  _  _
```

- `sig_a` at cnt=1, `sig_b` at cnt=2 AND cnt=4, `sig_c` at cnt=3
- `s1 = sig_a ##[1:5] sig_b` has two threads:
  - Thread 1: sig_a(1) ##1 sig_b(2) → ends at cnt=2
  - Thread 2: sig_a(1) ##3 sig_b(4) → ends at cnt=4

## Files
| File | Purpose |
|------|---------|
| `design.sv` | SystemVerilog design with embedded SVA assertions |
| `run.tcl` | JasperGold formal verification script |

## How to Run
```bash
jg -fpv run.tcl -proj ~/jgproject_first_match_example
```

## Key SVA Syntax
```systemverilog
(cnt == 3'd0) |=> first_match(s1) |-> ##1 sig_c;
```

## Assertions

| Assertion | Expected | Description |
|-----------|----------|-------------|
| `a_fm` | PROVED | `first_match` keeps only Thread 1 (ends cnt=2), `##1 sig_c(3)=1` |
| `a_fm_fail` | CEX | Without `first_match`, Thread 2 (ends cnt=4) requires `sig_c(5)=0` → fails |

## Fail Case Explanation
Without `first_match`, `s1 |-> ##1 sig_c` creates obligations for ALL matching threads. Thread 2 matches sig_b at cnt=4, then `##1 sig_c(5)=0` — sig_c is only at cnt=3, not cnt=5. This thread fails, producing a counterexample. `first_match` eliminates Thread 2, keeping only Thread 1 which correctly leads to sig_c.
