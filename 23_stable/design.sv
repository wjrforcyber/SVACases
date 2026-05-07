// $stable Sampled Value Function
// $stable(sig) — true if sig's sampled value equals previous clock's sampled value
module stable_example (
    input  logic        clk,
    input  logic        rst,
    input  logic        oe_n,
    output logic [7:0]  rd_data
);

    logic [7:0] data;

    always_ff @(posedge clk) begin
        if (!rst)
            data <= 8'd0;
        else if (oe_n)
            data <= data;
        else
            data <= data + 8'd1;
    end

    assign rd_data = data;

    // When oe_n rises (0→1), data starts being held.
    // One clock later (|=>), data is guaranteed stable.
    property p_stable;
        @(posedge clk) disable iff (!rst)
        $rose(oe_n) |=> $stable(rd_data);
    endproperty

    a_stable: assert property (p_stable)
        $info("PASS");
    else
        $error("FAIL");

    // FAIL: when oe_n falls (1→0), data starts changing
    // One clock later, data has changed → $stable is false
    property p_stable_fail;
        @(posedge clk) disable iff (!rst)
        $fell(oe_n) |=> $stable(rd_data);
    endproperty

    a_stable_fail: assert property (p_stable_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
