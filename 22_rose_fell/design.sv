// ============================================================================
// $rose and $fell Sampled Value Functions
// Detect rising/falling edges between two consecutive clock edges
// ============================================================================
module rose_fell_example (
    input  logic clk,
    input  logic rst,
    input  logic intr,
    input  logic frame_,
    output logic iack,
    output logic ldp_
);

    // iack rises 1 clock after intr rises
    logic intr_d1;
    always_ff @(posedge clk) begin
        if (!rst) begin
            intr_d1 <= 1'b0;
            iack    <= 1'b0;
        end else begin
            intr_d1 <= intr;
            iack    <= intr && !intr_d1;
        end
    end

    // ldp_ falls (1→0) 1 clock after frame_ rises
    logic frame_d1;
    always_ff @(posedge clk) begin
        if (!rst) begin
            frame_d1 <= 1'b0;
            ldp_     <= 1'b1;
        end else begin
            frame_d1 <= frame_;
            if (frame_ && !frame_d1)
                ldp_ <= 1'b0;
            else
                ldp_ <= 1'b1;
        end
    end

    // $rose: When intr rises, iack rises the next clock
    property p_rose;
        @(posedge clk) disable iff (!rst)
        $rose(intr) |=> $rose(iack);
    endproperty

    // $fell: When frame_ rises, ldp_ must fall within 1-2 clocks
    property p_fell;
        @(posedge clk) disable iff (!rst)
        $rose(frame_) |-> ##[1:2] $fell(ldp_);
    endproperty

    a_rose: assert property (p_rose)
        $info("PASS: $rose satisfied");
    else
        $error("FAIL: $rose check failed");

    a_fell: assert property (p_fell)
        $info("PASS: $fell satisfied");
    else
        $error("FAIL: $fell check failed");

    // FAIL CASE: $rose(intr) |-> $rose(iack) — same clock instead of next
    // iack rises 1 clock after intr, not at the same clock
    property p_rose_fail;
        @(posedge clk) disable iff (!rst)
        $rose(intr) |-> $rose(iack);
    endproperty

    a_rose_fail: assert property (p_rose_fail)
        $info("PASS: iack rises same clock as intr");
    else
        $error("FAIL: iack response is 1 clock later, not same clock");

endmodule
