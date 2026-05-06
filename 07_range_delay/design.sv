// ============================================================================
// Range Clock Delay Operator: ##[m:n]
// Wait between m and n clock edges for the next expression
// First match wins — property passes at the first occurrence within range
// ============================================================================
module range_delay (
    input  logic clk,
    input  logic rst,
    input  logic req,
    output logic ack
);

    // ack arrives exactly 3 clocks after req (3-stage pipeline)
    logic d1, d2;

    always_ff @(posedge clk) begin
        if (!rst) begin
            d1  <= 1'b0;
            d2  <= 1'b0;
            ack <= 1'b0;
        end else begin
            d1  <= req;
            d2  <= d1;
            ack <= d2;
        end
    end

    // ack timeline relative to $rose(req):
    //   Clock N:   $rose(req)=1 → trigger
    //   Clock N+1: ack=0
    //   Clock N+2: ack=0
    //   Clock N+3: ack=1  ← within ##[1:5]
    //   Clock N+4: ack=0

    property p_range_delay;
        @(posedge clk) disable iff (!rst)
        $rose(req) |-> ##[1:5] ack;
    endproperty

    a_range_delay: assert property (p_range_delay)
        $info("PASS: ack received within 1-5 clocks of req");
    else
        $error("FAIL: ack not received within 1-5 clocks of req");

    // FAIL CASE: tighter range ##[1:2] — ack arrives at clock 3, outside range
    property p_range_delay_fail;
        @(posedge clk) disable iff (!rst)
        $rose(req) |-> ##[1:2] ack;
    endproperty

    a_range_delay_fail: assert property (p_range_delay_fail)
        $info("PASS: ack within 1-2 clocks");
    else
        $error("FAIL: ack arrives at clock 3, but range is only ##[1:2]");

endmodule
