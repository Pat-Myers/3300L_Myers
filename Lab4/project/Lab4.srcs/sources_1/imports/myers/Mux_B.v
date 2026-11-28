`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/31/2026 02:06:47 PM
// Design Name: 
// Module Name: Mux_B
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

module Mux(x, y, s, m);
    parameter N = 4;
    input [N-1:0] x,y;
    input s;
    output [N-1:0] m;
    
    assign m = (s) ? x:y;
    
endmodule
