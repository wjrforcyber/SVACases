// Non-Consecutive Repetition Operator: [=m]
// expr [=m] — expr true exactly m times, not necessarily consecutive
module non_consecutive_repetition (
    input  logic clk,
    input  logic rst,
    output logic data_valid,
    output logic data_done
);

    logic [2:0] cnt;

    always_ff @(posedge clk) begin
        if (!rst)
            cnt <= 3'd0;
        else
            cnt <= cnt + 3'd1;
    end

    assign data_valid = (cnt == 3'd1) || (cnt == 3'd3) || (cnt == 3'd5);
    assign data_done  = (cnt == 3'd7);

    // Timeline (cnt=0..7): _ V _ V _ V _ D
    // data_valid occurs 3 times non-consecutively, then data_done

    property p_non_consec;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |-> data_valid [=3] ##1 data_done;
    endproperty

    a_non_consec: assert property (p_non_consec)
        $info("PASS");
    else
        $error("FAIL");

    property p_non_consec_fail;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |-> data_valid [=1] ##1 data_done;
    endproperty

    a_non_consec_fail: assert property (p_non_consec_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
