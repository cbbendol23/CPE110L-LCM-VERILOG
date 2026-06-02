module MULT (
    output reg [31:0] out, // 32-bit output to prevent overflow of 16-bit inputs
    input [15:0] in1,
    input [15:0] in2
);
    always @(*) begin
        out = in1 * in2;
    end
endmodule