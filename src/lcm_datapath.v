module LCM_datapath (
    output wire lt, gt, eq,                      
    output wire [15:0] lcm_out,                
    input wire [15:0] data_in,
    input wire clk,
    // GCF Control lines
    input wire ldA, ldB, sel1, sel2, sel_in,
    // LCM Control lines
    input wire ld_origA, ld_origB               
);

    wire [15:0] gcf_regA, gcf_regB;
    wire [15:0] origA_out, origB_out;
    wire [31:0] product;

    PIPO Reg_OrigA (.data_out(origA_out), .data_in(data_in), .load(ld_origA), .clk(clk));
    PIPO Reg_OrigB (.data_out(origB_out), .data_in(data_in), .load(ld_origB), .clk(clk));

    wire [15:0] x, y, Subout, bus_in;
    
    MUX MUX_load   (.out(bus_in),   .in0(Subout),   .in1(data_in), .sel(sel_in));
    PIPO Reg_A     (.data_out(gcf_regA), .data_in(bus_in), .load(ldA),    .clk(clk));
    PIPO Reg_B     (.data_out(gcf_regB), .data_in(bus_in), .load(ldB),    .clk(clk));
    MUX MUX_IN1    (.out(x),        .in0(gcf_regA), .in1(gcf_regB), .sel(sel1));
    MUX MUX_IN2    (.out(y),        .in0(gcf_regA), .in1(gcf_regB), .sel(sel2));
    COMPARE COMP   (.lt(lt), .gt(gt), .eq(eq), .data1(gcf_regA), .data2(gcf_regB));
    SUB SB         (.out(Subout),   .in1(x),        .in2(y));

    MULT multiplier_inst (.out(product), .in1(origA_out), .in2(origB_out));
    DIV divider_inst     (.out(lcm_out), .num(product),   .den(gcf_regA));

endmodule