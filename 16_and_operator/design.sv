// and Operator
// seq1 and seq2 — both must match; completes when the longer one finishes
module and_operator (
    input  logic clk,
    input  logic rst,
    output logic sig_a,
    output logic sig_b,
    output logic sig_c,
    output logic sig_d
);

    logic [2:0] cnt;

    always_ff @(posedge clk) begin
        if (!rst)
            cnt <= 3'd0;
        else
            cnt <= cnt + 3'd1;
    end

    assign sig_a = (cnt == 3'd1);
    assign sig_b = (cnt == 3'd3);
    assign sig_c = (cnt == 3'd1);
    assign sig_d = (cnt == 3'd4);

    // s1: sig_a ##2 sig_b  →  3 clocks (cnt=1..3)
    // s2: sig_c ##3 sig_d  →  4 clocks (cnt=1..4)
    // 'and' completes at max(3,4) = 4

    sequence s1;
        sig_a ##2 sig_b;
    endsequence

    sequence s2;
        sig_c ##3 sig_d;
    endsequence

    property p_and;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |=> s1 and s2;
    endproperty

    a_and: assert property (p_and)
        $info("PASS");
    else
        $error("FAIL");

    // FAIL: intersect requires same-length sequences
    // s1 is 3 clocks, s2 is 4 clocks → different lengths → fail
    property p_and_fail;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |=> s1 intersect s2;
    endproperty

    a_and_fail: assert property (p_and_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
