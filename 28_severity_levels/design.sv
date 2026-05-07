// ============================================================================
// Severity Levels in Assertions
// $fatal, $error (default), $warning, $info
// ============================================================================
module severity_levels (
    input  logic        clk,
    input  logic        rst,
    input  logic        valid,
    output logic [3:0]  data
);

    // data is always in [0:10] — a 4-bit counter that wraps at 10
    always_ff @(posedge clk) begin
        if (!rst)
            data <= 4'd0;
        else if (data >= 4'd10)
            data <= 4'd0;
        else
            data <= data + 4'd1;
    end

    property p_data_range;
        @(posedge clk) disable iff (!rst)
        valid |-> (data inside {[0:10]});
    endproperty

    a_fatal: assert property (p_data_range)
        $info("PASS: data in range");
    else
        $fatal(1, "FATAL: data=%0d out of range!", data);

    a_error: assert property (p_data_range)
        $info("PASS: data in range");
    else
        $error("ERROR: data=%0d out of range at time %0t", data, $time);

    a_warn: assert property (p_data_range)
        $info("PASS: data in range");
    else
        $warning("WARNING: data=%0d near boundary", data);

    a_info: assert property (p_data_range)
        $info("INFO: data=%0d validated", data);

    // FAIL CASE: tighter range [0:5] — data can be 6-10 too
    property p_data_range_fail;
        @(posedge clk) disable iff (!rst)
        valid |-> (data inside {[0:5]});
    endproperty

    a_tight_range_fail: assert property (p_data_range_fail)
        $info("PASS: data in [0:5]");
    else
        $error("FAIL: data can be 0-10, not just 0-5");

endmodule
