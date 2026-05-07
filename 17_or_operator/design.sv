// ============================================================================
// or Operator
// Either sequence matching is sufficient
// Completes when the FIRST (shorter) sequence finishes
// ============================================================================
module or_operator (
    input  logic clk,
    input  logic rst,
    input  logic req,
    output logic ack,
    output logic timeout
);

    // ack arrives 3 clocks after req (always, no timeout needed)
    logic d1, d2;

    always_ff @(posedge clk) begin
        if (!rst) begin
            d1      <= 1'b0;
            d2      <= 1'b0;
            ack     <= 1'b0;
            timeout <= 1'b0;
        end else begin
            d1      <= req;
            d2      <= d1;
            ack     <= d2;
            timeout <= 1'b0;
        end
    end

    // ack always arrives 3 clocks after req
    // The 'or' assertion passes because ack_received always matches
    // The fail assertion (ack only, no timeout) also passes — ack always comes

    sequence ack_received;
        ##[1:5] ack;
    endsequence

    sequence timeout_occurred;
        ##6 timeout;
    endsequence

    property p_or;
        @(posedge clk) disable iff (!rst)
        req |=> ack_received or timeout_occurred;
    endproperty

    a_or: assert property (p_or)
        $info("PASS: either ack or timeout received");
    else
        $error("FAIL: neither ack nor timeout received");

    // FAIL CASE: ack must arrive at ##1 (1 clock) — too tight
    // ack arrives at 3 clocks, not 1
    property p_or_fail;
        @(posedge clk) disable iff (!rst)
        req |=> ##1 ack;
    endproperty

    a_or_fail: assert property (p_or_fail)
        $info("PASS: ack at 1 clock");
    else
        $error("FAIL: ack arrives at 3 clocks, not 1");

endmodule
