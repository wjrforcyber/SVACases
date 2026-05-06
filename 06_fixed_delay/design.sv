// ============================================================================
// Fixed Clock Delay Operator: ##m
// Wait exactly m clock edges before checking next expression
// ============================================================================
module fixed_delay (
    input  logic        clk,
    input  logic        rst,
    input  logic        trigger,
    output logic [3:0]  counter
);

    always_ff @(posedge clk) begin
        if (!rst)
            counter <= 4'd0;
        else
            counter <= counter + 4'd1;
    end

    // ##3: "exactly 3 clock edges later"
    // When trigger is high, check that 3 clocks later the counter
    // has increased by exactly 3 from its value at trigger time.
    // $past(counter, 3) at clock N+3 = counter value at clock N
    property p_fixed_delay;
        @(posedge clk) disable iff (!rst)
        trigger |-> ##3 (counter == $past(counter, 3) + 4'd3);
    endproperty

    a_fixed_delay: assert property (p_fixed_delay)
        $info("PASS: fixed delay satisfied");
    else
        $error("FAIL: fixed delay not satisfied");

    // FAIL CASE: ##2 instead of ##3 — counter only increases by 2 in 2 clocks, not 3
    property p_fixed_delay_fail;
        @(posedge clk) disable iff (!rst)
        trigger |-> ##2 (counter == $past(counter, 2) + 4'd3);
    endproperty

    a_fixed_delay_fail: assert property (p_fixed_delay_fail)
        $info("PASS: ##2 +3 satisfied");
    else
        $error("FAIL: ##2 only gives +2, not +3");

endmodule
