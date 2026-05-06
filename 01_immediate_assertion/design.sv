// ============================================================================
// Immediate Assertion
// Type: Non-temporal, combinatorial check in procedural block
// ============================================================================
module immediate_assertion (
    input  logic clk,
    input  logic rst,
    input  logic a,
    input  logic b,
    output logic y
);

    always_comb begin
        y = a & b;
    end

    always @(posedge clk) begin
        check_ab_y: assert (a && b -> y == 1'b1)
            $info("PASS: y=a&b holds at time %0t", $time);
        else
            $error("FAIL: a= %b, b= %b, y= %b at time %0t", a, b, y, $time);

        check_ab_y_fail: assert (a && b -> y == 1'b0)
            $info("PASS: y==0 holds at time %0t", $time);
        else
            $error("FAIL: expected y==0 but y= %b", y);
    end

endmodule
