// Formal Arguments (Parameterized Assertions)
// Reusable property templates with formal arguments
module formal_arguments (
    input  logic        clk,
    input  logic        rst,
    input  logic        oe_n,
    input  logic        we_n,
    output logic [7:0]  rd_data,
    output logic [7:0]  wr_data
);

    logic [7:0] rd_reg;
    always_ff @(posedge clk) begin
        if (!rst)
            rd_reg <= 8'd0;
        else if (oe_n)
            rd_reg <= rd_reg;
        else
            rd_reg <= rd_reg + 8'd1;
    end
    assign rd_data = rd_reg;

    logic [7:0] wr_reg;
    always_ff @(posedge clk) begin
        if (!rst)
            wr_reg <= 8'd0;
        else if (we_n)
            wr_reg <= wr_reg;
        else
            wr_reg <= wr_reg + 8'd1;
    end
    assign wr_data = wr_reg;

    // When refSig rises (inactive), StableSig is guaranteed stable one clock later
    property noChangeSig (refSig, StableSig);
        @(posedge clk) disable iff (!rst)
        $rose(refSig) |=> $stable(StableSig);
    endproperty

    CheckRd: assert property (noChangeSig(oe_n, rd_data))
        $info("PASS");
    else
        $error("FAIL");

    CheckWr: assert property (noChangeSig(we_n, wr_data))
        $info("PASS");
    else
        $error("FAIL");

    // FAIL: when refSig falls (active), data starts changing
    property changeWhenActive (refSig, StableSig);
        @(posedge clk) disable iff (!rst)
        $fell(refSig) |=> $stable(StableSig);
    endproperty

    CheckRd_fail: assert property (changeWhenActive(oe_n, rd_data))
        $info("PASS");
    else
        $error("FAIL");

endmodule
