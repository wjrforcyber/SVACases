// GoTo Repetition Range Operator: [->m:n]
// expr [->m:n] — expr true between m and n times (goto style)
module goto_repetition_range (
    input  logic clk,
    input  logic rst,
    output logic data_valid,
    output logic data_done
);

    logic [3:0] cnt;

    always_ff @(posedge clk) begin
        if (!rst)
            cnt <= 4'd0;
        else if (cnt < 4'd15)
            cnt <= cnt + 4'd1;
    end

    assign data_valid = (cnt == 4'd1) || (cnt == 4'd3) || (cnt == 4'd5);
    assign data_done  = (cnt == 4'd6);

    // One-shot: cnt runs 0→15 then stops. Pattern occurs exactly once.
    // Timeline: cnt=0 _ 1=V 2=_ 3=V 4=_ 5=V 6=D 7..15=_

    // CORRECT: [->2:4] matches 2-4 goto occurrences of data_valid
    property p_goto_range;
        @(posedge clk) disable iff (!rst)
        (cnt == 4'd0) |-> data_valid [->2:4] ##1 data_done;
    endproperty

    a_goto_range: assert property (p_goto_range)
        $info("PASS");
    else
        $error("FAIL");

    // FAIL: [*3] requires 3 CONSECUTIVE clocks of data_valid — impossible here
    // data_valid is at cnt=1,3,5 (non-consecutive), so [*3] never matches
    property p_goto_range_fail;
        @(posedge clk) disable iff (!rst)
        (cnt == 4'd0) |-> data_valid [*3] ##1 data_done;
    endproperty

    a_goto_range_fail: assert property (p_goto_range_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
