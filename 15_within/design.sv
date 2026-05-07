// within Operator
// seq1 within seq2 — seq1 must start/end within seq2's window
module within_example (
    input  logic clk,
    input  logic rst,
    output logic req,
    output logic ack,
    output logic frame_end
);

    logic [2:0] cnt;

    always_ff @(posedge clk) begin
        if (!rst)
            cnt <= 3'd0;
        else
            cnt <= cnt + 3'd1;
    end

    assign req       = (cnt == 3'd1);
    assign ack       = (cnt == 3'd3);
    assign frame_end = (cnt == 3'd5);

    // Timeline (cnt=0..5): _ R _ A _ F
    // req_ack (R..A) fits within frame_window (start..F)

    sequence req_ack;
        req ##2 ack;
    endsequence

    sequence frame_window;
        1 ##4 frame_end;
    endsequence

    property p_within;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |=> req_ack within frame_window;
    endproperty

    a_within: assert property (p_within)
        $info("PASS");
    else
        $error("FAIL");

    property p_within_fail;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |=> frame_window within req_ack;
    endproperty

    a_within_fail: assert property (p_within_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
