// ============================================================================
// Design Module — simple 4-bit counter with overflow detection
// This file contains ONLY the design, no assertions
// ============================================================================

module simple_counter (
    input  logic clk,
    input  logic rst,
    input  logic enable,
    output logic [3:0] count,
    output logic overflow
);
    logic [3:0] cnt;

    always_ff @(posedge clk) begin
        if (!rst)
            cnt <= 4'd0;
        else if (enable)
            cnt <= cnt + 4'd1;
    end

    assign count    = cnt;
    assign overflow = (cnt == 4'd15) && enable;
endmodule

// Top-level wrapper — instantiates design only
// Assertions are bound separately via bindings.sva
module top_bind;
    logic clk, rst, enable;
    logic [3:0] count;
    logic overflow;

    simple_counter u_counter (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .count(count),
        .overflow(overflow)
    );
endmodule
