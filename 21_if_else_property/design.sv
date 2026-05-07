// if-else in Property
// if (cond) prop1 else prop2 — conditional property
module if_else_property (
    input  logic clk,
    input  logic rst,
    input  logic trigger,
    input  logic mode,
    output logic result_a,
    output logic result_b
);

    assign result_a = trigger & mode;
    assign result_b = trigger & ~mode;

    // When trigger=1 and mode=1: result_a=1
    // When trigger=1 and mode=0: result_b=1
    // The if-else property correctly selects the right result

    property p_conditional;
        @(posedge clk) disable iff (!rst)
        trigger |-> (if (mode) result_a else result_b);
    endproperty

    a_cond: assert property (p_conditional)
        $info("PASS");
    else
        $error("FAIL");

    // FAIL: swapped branches — when mode=1, checks result_b (=0)
    property p_conditional_fail;
        @(posedge clk) disable iff (!rst)
        trigger |-> (if (mode) result_b else result_a);
    endproperty

    a_cond_fail: assert property (p_conditional_fail)
        $info("PASS");
    else
        $error("FAIL");

endmodule
