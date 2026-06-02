module DIV (
    output reg [15:0] out,
    input [31:0] num,      // 32-bit numerator (Product of A*B)
    input [15:0] den       // 16-bit denominator (GCF result)
);
    always @(*) begin
        if (den != 0)
            out = num / den;
        else
            out = 16'd0; // Prevent division by zero
    end
endmodule