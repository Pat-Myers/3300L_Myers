`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/24/2026 12:52:57 PM
// Design Name: 
// Module Name: first_sseg_driver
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


module first_sseg_driver #(parameter n = 3)(
input [n-1:0] active_digit,
//input [n:0] num,
input DP_ctrl,
output [6:0] ssegout,
output [7:0]AN,
output DP
);

wire [7:0]an;
wire [n:0] num;

assign DP = ~DP_ctrl;
assign num = {1'b0, active_digit} + 1;
assign AN = (an ^ 8'b11111111);

decoder_generic DG(
.w(active_digit),
.en(1'b1),
.y(an)
);

hex2sseg ssegdriver(
.hex(num),
.sseg(ssegout)
);

endmodule
