// Non-Consecutive Repetition Range Operator: [=m:n]
// expr [=m:n] — expr true between m and n times, not necessarily consecutive
module non_consecutive_repetition_range (
    input  logic clk,
    input  logic rst,
    output logic rd_ack,
    output logic rd_done
);

    logic [3:0] cnt;

    always_ff @(posedge clk) begin
        if (!rst)
            cnt <= 4'd0;
        else if (cnt < 4'd15)
            cnt <= cnt + 4'd1;
    end

    assign rd_ack  = (cnt == 4'd1) || (cnt == 4'd3);
    assign rd_done = (cnt == 4'd5);

    // One-shot: cnt runs 0→15 then stops. Pattern occurs exactly once.
    // Timeline: cnt=0 _ 1=A 2=_ 3=A 4=_ 5=D 6..15=_

    // CORRECT: [=2:4] matches 2 non-consecutive occurrences of rd_ack
    property p_non_consec_range;
        @(posedge clk) disable iff (!rst)
        (cnt == 4'd0) |-> rd_ack [=2:4] ##1 rd_done;
    endproperty

    a_non_consec_range: assert property (p_non_consec_range)
        $info("PASS");
    else
        $error("FAIL");

    // FAIL: [*2] requires 2 CONSECUTIVE clocks of rd_ack — impossible here
    // rd_ack is at cnt=1 and cnt=3 (non-consecutive), so [*2] never matches
    property p_non_consec_range_fail;
        @(posedge clk) disable iff (!rst)
        (cnt == 4'd0) |-> rd_ack [*2] ##1 rd_done;
    endproperty

    a_non_consec_range_fail: assert property (p_non_consec_range_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
