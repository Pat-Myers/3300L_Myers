`timescale 1ns / 1ps

module even_odd_conseq00(
    input clk, resetn, x,
    output reg y
    );
    
        reg [2:0] current_state, next_state;
                
        always @*
        begin
            next_state = 3'b000;
            y = 1'b0;
            case(current_state)
                0: next_state = x ? 3'b001 : 3'b010;
                1: next_state = x ? 3'b000 : 3'b101;
                2: next_state = x ? 3'b001 : 3'b011;
                3: next_state = x ? 3'b100 : 3'b011;
                4: begin
                    next_state = x ? 3'b011 : 3'b100;
                    y = 1'b1;
                end
                5: next_state = x ? 3'b000 : 3'b100;
                default: begin
                    next_state = 3'b000;
                    y = 1'b0;
                end 
            endcase
        end
        
        always @(posedge clk or negedge resetn)
        begin
            if (!resetn)
            current_state = 3'b000;
            else 
            current_state <= next_state;
        end
endmodule
