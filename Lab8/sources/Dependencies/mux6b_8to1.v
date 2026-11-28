`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/07/2026 10:22:51 PM
// Design Name: 
// Module Name: mux6b_8to1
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


module mux6b_8to1(
input [5:0] d0, d1, d2, d3, d4, d5, d6, d7,
input [2:0] sel,
output reg [5:0] d_out
);

    always @(*)
    begin
        case(sel)
            3'b000: d_out = d0;
            3'b001: d_out = d1;
            3'b010: d_out = d2;
            3'b011: d_out = d3;
            3'b100: d_out = d4;
            3'b101: d_out = d5;
            3'b110: d_out = d6;
            3'b111: d_out = d7;
            default: d_out = 6'b000000;
        endcase
    end

endmodule
