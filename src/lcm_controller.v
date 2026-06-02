module LCM_controller (
    input clk, reset, start,
    input lt, gt, eq,
    output reg ldA, ldB, sel1, sel2, sel_in, 
    output reg ld_origA, ld_origB,           
    output reg done
);

    localparam S_WAIT     = 3'b000, // S0: Wait for start
               S_LDA      = 3'b001, // S1: Load A & OrigA
               S_LDB      = 3'b010, // S2: Load B & OrigB
               S_COMPARE  = 3'b011, // S3: Compare loop
               S_UPDATE_A = 3'b100, // S4: A = A - B
               S_UPDATE_B = 3'b101, // S5: B = B - A
               S_DONE     = 3'b110; // S6: Calculations completed

    reg [2:0] state;

    always @(posedge clk) begin
        if (reset) begin
            state <= S_WAIT;
        end else begin
            case (state)
                S_WAIT:     if (start) state <= S_LDA;
                S_LDA:      state <= S_LDB;
                S_LDB:      state <= S_COMPARE;
                S_COMPARE:  begin
                                if (eq)       state <= S_DONE; // GCF found! Proceed to LCM output
                                else if (lt)  state <= S_UPDATE_B; 
                                else if (gt)  state <= S_UPDATE_A;
                            end
                S_UPDATE_A: state <= S_COMPARE;
                S_UPDATE_B: state <= S_COMPARE;
                S_DONE:     if (!start) state <= S_WAIT;
                default:    state <= S_WAIT;
            endcase
        end
    end

    always @(*) begin
        ldA = 0; ldB = 0; sel1 = 0; sel2 = 0; sel_in = 0;
        ld_origA = 0; ld_origB = 0; done = 0;

        case (state)
            S_LDA: begin 
                ldA = 1; 
                ld_origA = 1;  
                sel_in = 1; 
            end
            S_LDB: begin 
                ldB = 1; 
                ld_origB = 1;  
                sel_in = 1; 
            end
            S_UPDATE_A: begin 
                sel1 = 0; sel2 = 1; ldA = 1; sel_in = 0; 
            end
            S_UPDATE_B: begin 
                sel1 = 1; sel2 = 0; ldB = 1; sel_in = 0; 
            end
            S_DONE: begin 
                done = 1; 
            end
        endcase
    end
endmodule