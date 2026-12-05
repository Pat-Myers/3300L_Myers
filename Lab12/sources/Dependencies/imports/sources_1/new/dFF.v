`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/19/2026 12:52:25 PM
// Design Name: 
// Module Name: dFF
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


module dFF(
    input clk, resetn, D,
    output reg Q
    );
    
    always @(posedge clk or negedge resetn)
    begin
        if (!resetn)
            Q <= 1'b0;
        else
            Q <= D;
    end
    
endmodule
