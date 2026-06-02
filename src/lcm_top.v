module LCM_Top (
    input clk,
    input reset,
    input start,
    input [15:0] data_in,
    output [15:0] lcm_out,
    output done
);

    wire lt, gt, eq;
    wire ldA, ldB, sel1, sel2, sel_in;
    wire ld_origA, ld_origB;

    // Instantiate Controller
    LCM_controller controller_inst (
        .clk(clk), .reset(reset), .start(start),
        .lt(lt), .gt(gt), .eq(eq),
        .ldA(ldA), .ldB(ldB), .sel1(sel1), .sel2(sel2), .sel_in(sel_in),
        .ld_origA(ld_origA), .ld_origB(ld_origB),
        .done(done)
    );

    // Instantiate Datapath
    LCM_datapath datapath_inst (
        .clk(clk), .data_in(data_in),
        .lt(lt), .gt(gt), .eq(eq),
        .ldA(ldA), .ldB(ldB), .sel1(sel1), .sel2(sel2), .sel_in(sel_in),
        .ld_origA(ld_origA), .ld_origB(ld_origB),
        .lcm_out(lcm_out)
    );

endmodule