// throughout Operator
// expr throughout seq — expr must hold at every clock of the sequence
module throughout_example (
    input  logic clk,
    input  logic rst,
    output logic burst_data,
    output logic burst_end,
    output logic enable
);

    logic [2:0] cnt;

    always_ff @(posedge clk) begin
        if (!rst)
            cnt <= 3'd0;
        else
            cnt <= cnt + 3'd1;
    end

    assign burst_data = (cnt == 3'd1) || (cnt == 3'd2);
    assign burst_end  = (cnt == 3'd3);
    assign enable     = (cnt >= 3'd1) && (cnt <= 3'd3);

    // Timeline (cnt=0..3): _ DD E _
    // enable HIGH throughout burst_data[*2] ##1 burst_end

    sequence burst_cycle;
        burst_data [*2] ##1 burst_end;
    endsequence

    property p_throughout;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |=> enable throughout burst_cycle;
    endproperty

    a_throughout: assert property (p_throughout)
        $info("PASS");
    else
        $error("FAIL");

    property p_throughout_fail;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |=> !enable throughout burst_cycle;
    endproperty

    a_throughout_fail: assert property (p_throughout_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
