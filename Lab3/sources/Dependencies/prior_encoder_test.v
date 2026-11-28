`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/24/2026 12:17:05 PM
// Design Name: 
// Module Name: prior_encoder_test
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


module prior_encoder_test
#(parameter n = 16)(
input [n-1:0] in,
output z,
output [7:0] an,
output [6:0] ssegout
);

wire [$clog2(n) - 1:0] PEout;

assign an = 8'b11111110;

priority_encoder_generic #(.N(16)) PE16by4(
.w(in),
.z(z),
.y(PEout)
);

hex2sseg ssegdriver(
.hex(PEout),
.sseg(ssegout)
);

endmodule
