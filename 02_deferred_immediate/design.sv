// ============================================================================
// Deferred Immediate Assertion
// Type: Non-temporal, glitch-filtered combinatorial check
// ============================================================================
module deferred_immediate (
    input  logic clk,
    input  logic rst,
    input  logic a,
    output logic not_a
);

    assign not_a = !a;

    // Deferred immediate assertion using 'assert final'
    // Waits until end of time step when all values have settled
    // Unlike immediate assertion, this will NOT glitch
    check_inv: assert final (not_a != a)
        $info("PASS: not_a != a");
    else
        $error("FAIL: not_a == a (glitch)");

    // FAIL CASE: impossible condition — not_a can never equal a
    check_inv_fail: assert final (not_a == a)
        $info("PASS: not_a == a");
    else
        $error("FAIL: not_a != a (impossible to satisfy)");

endmodule
