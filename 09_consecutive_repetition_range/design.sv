// ============================================================================
// Consecutive Repetition Range Operator: [*m:n]
// Signal must be true for m to n consecutive clock edges
// The qualifying event AFTER the range determines actual match length
// ============================================================================
module consecutive_repetition_range (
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

    property p_cons_range;
        @(posedge clk) disable iff (!rst)
        $rose(busy) |=> busy [*2:5] ##1 done;
    endproperty

    a_cons_range: assert property (p_cons_range)
        $info("PASS: busy [*2:5] ##1 done satisfied");
    else
        $error("FAIL: range consecutive check failed");

    // FAIL CASE: busy [*6:8] — busy only lasts ~3 clocks, range too high
    property p_cons_range_fail;
        @(posedge clk) disable iff (!rst)
        $rose(busy) |=> busy [*6:8] ##1 done;
    endproperty

    a_cons_range_fail: assert property (p_cons_range_fail)
        $info("PASS: busy [*6:8] ##1 done");
    else
        $error("FAIL: busy [*6:8] — busy only lasts ~3 clocks");

endmodule
