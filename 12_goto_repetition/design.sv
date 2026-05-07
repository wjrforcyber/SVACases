// GoTo Repetition Operator: [->m]
// expr [->m] — expr true exactly m times, last occurrence is the endpoint
module goto_repetition (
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

    assign data_valid = (cnt == 4'd1) || (cnt == 4'd3);
    assign data_done  = (cnt == 4'd4);

    // One-shot: cnt runs 0→15 then stops. Pattern occurs exactly once.
    // Timeline: cnt=0 _ 1=V 2=_ 3=V 4=D 5..15=_

    property p_goto;
        @(posedge clk) disable iff (!rst)
        (cnt == 4'd0) |-> data_valid [->2] ##1 data_done;
    endproperty

    a_goto: assert property (p_goto)
        $info("PASS");
    else
        $error("FAIL");

    // FAIL: expects data_done NOT to arrive, but it does at cnt=4
    property p_goto_fail;
        @(posedge clk) disable iff (!rst)
        (cnt == 4'd0) |-> data_valid [->2] ##1 !data_done;
    endproperty

    a_goto_fail: assert property (p_goto_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
