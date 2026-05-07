// ============================================================================
// $past Sampled Value Function
// Returns the value of an expression N clock edges in the past
// ============================================================================
module past_example (
    input  logic        clk,
    input  logic        rst,
    input  logic [3:0]  data_in,
    output logic [3:0]  data_out
);

    always_ff @(posedge clk) begin
        if (!rst)
            data_out <= 4'd0;
        else
            data_out <= data_in;
    end

    logic [3:0] data_delayed;

    always_ff @(posedge clk) begin
        if (!rst)
            data_delayed <= 4'd0;
        else
            data_delayed <= data_out;
    end

    // ##1 skips first clock where $past is undefined
    property p_past_one;
        @(posedge clk) disable iff (!rst)
        ##1 (data_out == $past(data_in, 1));
    endproperty

    property p_past_two;
        @(posedge clk) disable iff (!rst)
        ##1 (data_delayed == $past(data_in, 2));
    endproperty

    a_past_one: assert property (p_past_one)
        $info("PASS: data_out == $past(data_in, 1)");
    else
        $error("FAIL: $past 1-clock check failed");

    a_past_two: assert property (p_past_two)
        $info("PASS: data_delayed == $past(data_in, 2)");
    else
        $error("FAIL: $past 2-clock check failed");

    property p_past_fail;
        @(posedge clk) disable iff (!rst)
        ##1 (data_out == $past(data_in, 2));
    endproperty

    a_past_fail: assert property (p_past_fail)
        $info("PASS: data_out == $past(data_in, 2)");
    else
        $error("FAIL: data_out is 1 clock behind data_in, not 2");

endmodule
