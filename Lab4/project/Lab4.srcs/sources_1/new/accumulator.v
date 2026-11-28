`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/01/2026 03:10:07 PM
// Design Name: 
// Module Name: accumulator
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


module accumulator(
input [3:0] x,
input clk, load, addsub, reset,
output [7:0] an,
output [6:0] sseg
);

wire [3:0] sum, Q;
wire reset_db, load_db;
wire cout, overflow;

assign an = 8'b11111110;

button reset_debounce(clk, reset, reset_db);
button load_debounce(clk, load, load_db);

adder_subtractor adder_subtractor(Q, x, addsub, sum, cout, overflow);
register_load_res register(clk, load_db, reset_db, sum, Q);

hex2sseg hex2sseg(Q, sseg);

endmodule
