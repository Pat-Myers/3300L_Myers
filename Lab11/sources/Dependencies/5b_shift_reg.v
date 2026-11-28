`timescale 1ns / 1ps

module shift_reg5b(
    input clk, resetn, SI, shift,
    output reg [4:0] Q
    );
    
    always @(posedge clk or negedge resetn)
    begin
        if (!resetn)
            Q = 5'b00000;
        else begin
            if (shift)
                Q <= {Q[3:0], SI};
            else 
                Q <= Q; 
        end
    end
    
endmodule
