// ============================================================================
// Consecutive Repetition Operator: [*m]
// Signal must be true for exactly m CONSECUTIVE clock edges
// ============================================================================
module consecutive_repetition (
    input logic clk,
    input logic rst,
    input logic start,
    output logic busy,
    output logic done
);

    logic [2:0] count;

    always_ff @(posedge clk) begin
        if (!rst) begin
            count <= 3'd0;
            busy  <= 1'b0;
            done  <= 1'b0;
        end else if (start && !busy) begin
            busy  <= 1'b1;
            count <= 3'd0;
            done  <= 1'b0;
        end else if (busy) begin
            count <= count + 3'd1;
            if (count == 3'd3) begin
                busy <= 1'b0;
                done <= 1'b1;
            end
        end else begin
            done <= 1'b0;
        end
    end

    sequence busy_then_done;
        busy [*3] ##1 done;
    endsequence

    property p_consecutive;
        @(posedge clk) disable iff (!rst)
        $rose(busy) |=> busy [*3] ##1 done;
    endproperty

    a_consecutive: assert property (p_consecutive)
        $info("PASS: busy stays high consecutively then done asserts");
    else
        $error("FAIL: consecutive repetition check failed");

    // FAIL CASE: busy [*5] is too many — busy only lasts ~4 clocks
    property p_consecutive_fail;
        @(posedge clk) disable iff (!rst)
        $rose(busy) |=> busy [*5] ##1 done;
    endproperty

    a_consecutive_fail: assert property (p_consecutive_fail)
        $info("PASS: busy [*5] then done");
    else
        $error("FAIL: busy [*5] too long — busy only lasts ~4 clocks");

endmodule
