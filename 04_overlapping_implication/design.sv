// ============================================================================
// Overlapping Implication Operator: |->
// Antecedent and consequent evaluated at the SAME clock edge
// ============================================================================
module overlapping_implication (
    input  logic clk,
    input  logic rst,
    input  logic valid,
    output logic data_ready
);

    // data_ready is asserted at the SAME clock as valid (combinational)
    assign data_ready = valid;

    property p_overlap;
        @(posedge clk) disable iff (!rst)
        valid |-> data_ready;
    endproperty

    a_overlap: assert property (p_overlap)
        $info("PASS: data_ready asserted same clock as valid");
    else
        $error("FAIL: valid=1 but data_ready=0 at same clock");

    // FAIL CASE: using |=> (next clock) instead of |-> (same clock)
    // valid=1 at clock N does NOT guarantee valid=1 at clock N+1
    // so data_ready (which equals valid) will be 0 at clock N+1
    property p_overlap_fail;
        @(posedge clk) disable iff (!rst)
        valid |=> data_ready;
    endproperty

    a_overlap_fail: assert property (p_overlap_fail)
        $info("PASS: data_ready asserted 1 clock after valid");
    else
        $error("FAIL: |=> used but |-> was intended — data_ready same clock");

endmodule
