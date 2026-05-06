// ============================================================================
// Non-Overlapping Implication Operator: |=>
// Consequent starts ONE CLOCK after antecedent
// ============================================================================
module non_overlapping_implication (
    input logic clk,
    input logic rst,
    input logic req,
    output logic ack
);

    always_ff @(posedge clk) begin
        if (!rst)
            ack <= 1'b0;
        else
            ack <= req;
    end

    property p_non_overlap;
        @(posedge clk) disable iff (!rst)
        req |=> ack;
    endproperty

    a_non_overlap: assert property (p_non_overlap)
        $info("PASS: ack follows req by one clock");
    else
        $error("FAIL: req=1 but ack not 1 on next clock");

    // FAIL CASE: using |-> (same clock) instead of |=> (next clock)
    // ack is registered, so it lags req by 1 clock — won't be ready same clock
    property p_non_overlap_fail;
        @(posedge clk) disable iff (!rst)
        req |-> ack;
    endproperty

    a_non_overlap_fail: assert property (p_non_overlap_fail)
        $info("PASS: ack same clock as req");
    else
        $error("FAIL: |-> used but |=> was needed — ack is registered");

endmodule
