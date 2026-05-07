// ============================================================================
// disable iff Operator
// Disables the assertion when condition is true (typically used for reset)
// ============================================================================
module disable_iff_example (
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

    property p_with_disable;
        @(posedge clk) disable iff (!rst)
        req |=> ack;
    endproperty

    a_disable: assert property (p_with_disable)
        $info("PASS: req |=> ack with disable iff");
    else
        $error("FAIL: assertion failed outside reset");

    // FAIL CASE: using |-> (same clock) instead of |=> (next clock)
    // ack is registered, so it cannot appear at the same clock as req
    property p_disable_fail;
        @(posedge clk) disable iff (!rst)
        req |-> ack;
    endproperty

    a_disable_fail: assert property (p_disable_fail)
        $info("PASS: req |-> ack same clock");
    else
        $error("FAIL: ack is registered — arrives 1 clock after req, not same clock");

endmodule
