`timescale 1ns / 1ps

module conseq_sequence(
    input clk, resetn, x,
    output reg y
    );
    
    localparam [2:0] 
    s0 = 3'b000,
    s1 = 3'b001,
    s2 = 3'b010,
    s3 = 3'b011,
    s4 = 3'b100,
    s5 = 3'b101,
    s6 = 3'b110;
    
    reg [2:0] current_state, next_state;
    
    always @*
    begin
        next_state = s0;
        y = 1'b0;
        case (current_state)
            s0: next_state = x ? s4 : s1;
            s1: next_state = x ? s4 : s2;
            s2: next_state = x ? s4 : s3;
            s3: begin
                    y = 1'b1;
                    next_state = x ? s4 : s3;
                end
            s4: next_state = x ? s5 : s1;
            s5: next_state = x ? s6 : s1;
            s6: begin
                    y = 1'b1;
                    next_state = x ? s6 : s1;
                end
            default: begin
                        next_state = s0;
                        y = 1'b0;
                     end
        endcase
    end
    
    always @(posedge clk or negedge resetn)
    begin
        if (!resetn)
            current_state = s0;
        else
            current_state <= next_state;
    end
endmodule
