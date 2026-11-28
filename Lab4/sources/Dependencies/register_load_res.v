`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/01/2026 03:19:36 PM
// Design Name: 
// Module Name: register_load_res
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module register_load_res #(parameter N = 4)(
        input clk,
        input load,
        input reset,
        input [N - 1:0] I,
        output [N - 1:0] Q        
    );
    
    reg [N - 1:0] Q_reg, Q_next;
    
    always @(posedge clk)
    begin
        Q_reg <= Q_next;
    end
    
    // Next State logic
    always @(load, I, Q_reg, reset)
    begin
        case(reset)
            0: begin
                if (load)
                    Q_next = I;
                else
                    Q_next = Q_reg;
                end
            1: Q_next = 0;
        endcase
    end
        assign Q = Q_reg;
endmodule
