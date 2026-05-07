// first_match Operator
// first_match(seq) — keeps only the earliest thread of a range match
module first_match_example (
    input  logic clk,
    input  logic rst,
    output logic sig_a,
    output logic sig_b,
    output logic sig_c
);

    logic [2:0] cnt;

    always_ff @(posedge clk) begin
        if (!rst)
            cnt <= 3'd0;
        else
            cnt <= cnt + 3'd1;
    end

    assign sig_a = (cnt == 3'd1);
    assign sig_b = (cnt == 3'd2) || (cnt == 3'd4);
    assign sig_c = (cnt == 3'd3);

    // sig_a at cnt=1, sig_b at cnt=2 AND cnt=4, sig_c at cnt=3
    // s1 = sig_a ##[1:5] sig_b has two threads:
    //   Thread 1: sig_a(1) ##1 sig_b(2)  → ends at cnt=2
    //   Thread 2: sig_a(1) ##3 sig_b(4)  → ends at cnt=4

    sequence s1;
        sig_a ##[1:5] sig_b;
    endsequence

    // first_match keeps only Thread 1 → endpoint cnt=2 → sig_c(3) = 1
    property p_first_match;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |=> first_match(s1) |-> ##1 sig_c;
    endproperty

    a_fm: assert property (p_first_match)
        $info("PASS");
    else
        $error("FAIL");

    // FAIL: without first_match, Thread 2 survives
    // Thread 2 ends at cnt=4 → ##1 sig_c(5) = 0 → fails
    property p_fm_fail;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |=> s1 |-> ##1 sig_c;
    endproperty

    a_fm_fail: assert property (p_fm_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
