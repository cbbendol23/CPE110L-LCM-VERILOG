`timescale 1ns / 1ps

module lcm_tb;

    reg clk;
    reg reset;
    reg start;
    reg [15:0] data_in;
    wire [15:0] lcm_out;
    wire done;

    // Instantiate LCM Top Module
    LCM_Top uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .data_in(data_in),
        .lcm_out(lcm_out),
        .done(done)
    );

    // Generate 10ns Clock
    always #5 clk = ~clk;

    initial begin
        // GTKWave Configuration setup
        $dumpfile("lcm_sim.vcd");
        $dumpvars(0, lcm_tb);

        // 1. Initialize
        clk = 0;
        reset = 1;
        start = 0;
        data_in = 0;

        // 2. Release Reset
        #10 reset = 0;
        
        // 3. Pulse Start
        #10 start = 1;
        
        // 4. Input A = 15
        #10 data_in = 16'd15;
        
        // 5. Input B = 10
        #10 data_in = 16'd10;
        
        // De-assert start
        #10 start = 0;

        // 6. Wait for calculations to finish
        wait(done == 1);
        #10;
        
        $display("----------------------------------------------");
        $display("LCM Calculation Complete!");
        $display("Inputs Evaluated: 15 and 10");
        $display("Expected Output: 30 | Hardware Output: %d", lcm_out);
        $display("----------------------------------------------");
        $finish;
    end

endmodule