// ============================================================================
// not Operator
// Negates a property — passes when inner property FAILS
// Used to check that something does NOT happen
// ============================================================================
module not_operator (
    input  logic clk,
    input  logic rst,
    output logic [2:0] state
);

    parameter IDLE   = 3'd0;
    parameter S1     = 3'd1;
    parameter S2     = 3'd2;
    parameter S3     = 3'd3;

    // Simple state machine: IDLE → S1 → S2 → S3 → IDLE (never stuck)
    always_ff @(posedge clk) begin
        if (!rst) begin
            state <= IDLE;
        end else begin
            case (state)
                IDLE: state <= S1;
                S1:   state <= S2;
                S2:   state <= S3;
                S3:   state <= IDLE;
                default: state <= IDLE;
            endcase
        end
    end

    // State changes every clock, so it can't be stuck for 4 clocks
    property p_not_stuck;
        @(posedge clk) disable iff (!rst)
        (state != IDLE) |-> not (state == $past(state) [*4]);
    endproperty

    a_not_stuck: assert property (p_not_stuck)
        $info("PASS: state machine not stuck");
    else
        $error("FAIL: state stuck for 4 clocks while not IDLE");

    // FAIL CASE: [*2] — state CAN repeat for 2 clocks? No, state changes every clock
    // so even [*1] (state repeats for 1 clock) should fail
    // Actually [*1] means state == $past(state) for 1 clock — this is 0 repetitions
    // [*2] means state == $past(state) for 2 consecutive clocks — impossible
    // Let's use [*0] which is vacuously true, making 'not' always fail
    property p_not_stuck_fail;
        @(posedge clk) disable iff (!rst)
        not (state == S1);
    endproperty

    a_not_stuck_fail: assert property (p_not_stuck_fail)
        $info("PASS: state never equals S1");
    else
        $error("FAIL: state machine visits S1, so 'not (state == S1)' fails");

endmodule
