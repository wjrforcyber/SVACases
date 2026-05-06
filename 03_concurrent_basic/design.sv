// ============================================================================
// Concurrent Assertion Basics
// Type: Temporal domain, clock-edge-based assertion
// Demonstrates: sequence + property + assert structure
// ============================================================================
module concurrent_basic (
    input  logic clk,
    input  logic rst,
    input  logic cStart,
    output logic req,
    output logic gnt
);

    // req is asserted combinationally at the same clock as cStart
    assign req = cStart;

    // gnt is asserted exactly 2 clocks after cStart (pipeline delay)
    logic gnt_d1;

    always_ff @(posedge clk) begin
        if (!rst) begin
            gnt_d1 <= 1'b0;
            gnt    <= 1'b0;
        end else begin
            gnt_d1 <= cStart;
            gnt    <= gnt_d1;
        end
    end

    // gnt timeline relative to cStart:
    //   Clock N:   cStart=1 → req=1 (same clock, combinational)
    //   Clock N+1: gnt_d1=1 (1 clock pipeline)
    //   Clock N+2: gnt=1    (2 clock pipeline)

    sequence sr1;
        req ##2 gnt;
    endsequence

    property pr1;
        @(posedge clk) disable iff (!rst)
        cStart |-> sr1;
    endproperty

    reqGnt: assert property (pr1)
        $info("reqGnt PASS");
    else
        $error("reqGnt FAIL: cStart=1 but req/gnt sequence failed");

    // FAIL CASE: wrong delay — req ##1 gnt instead of req ##2 gnt
    // gnt arrives at clock N+2, not N+1, so ##1 will fail
    property pr1_fail;
        @(posedge clk) disable iff (!rst)
        cStart |-> req ##1 gnt;
    endproperty

    reqGnt_fail: assert property (pr1_fail)
        $info("reqGnt_fail PASS");
    else
        $error("reqGnt_fail: expected gnt 1 clock after req, but it takes 2");

endmodule
