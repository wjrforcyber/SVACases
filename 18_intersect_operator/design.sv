// intersect Operator
// seq1 intersect seq2 — both must match AND have the same length
module intersect_operator (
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
    assign sig_d = (cnt == 3'd3);

    // s1: sig_a ##2 sig_b  →  3 clocks (cnt=1..3)
    // s2: sig_c ##2 sig_d  →  3 clocks (cnt=1..3)
    // Same length → intersect succeeds

    sequence s1;
        sig_a ##2 sig_b;
    endsequence

    sequence s2;
        sig_c ##2 sig_d;
    endsequence

    property p_intersect;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |=> s1 intersect s2;
    endproperty

    a_intersect: assert property (p_intersect)
        $info("PASS");
    else
        $error("FAIL");

    // FAIL: s4 has different length (4 clocks vs s1's 3 clocks)
    sequence s4;
        sig_c ##3 sig_d;
    endsequence

    property p_intersect_fail;
        @(posedge clk) disable iff (!rst)
        (cnt == 3'd0) |=> s1 intersect s4;
    endproperty

    a_intersect_fail: assert property (p_intersect_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
