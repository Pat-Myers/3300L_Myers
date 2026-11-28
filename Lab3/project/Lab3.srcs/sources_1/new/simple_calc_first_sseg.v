`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/24/2026 01:44:05 PM
// Design Name: 
// Module Name: simple_calc_first_sseg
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


module simple_calc_first_sseg #(parameter n = 4)(
input [n-1:0] X, Y,
input [1:0] dig_ctrl,
input [1:0] op_sel,
output [6:0] sseg_out,
output [7:0] AN,
output carryout, overflow,
output [3:0] digit_sel
);

wire [7:0] calculator_out;
wire [11:0] bcd_out;
wire [6:0] sseg_1, sseg_10, sseg_100;
wire [3:0] digit_selected;
wire digit1, digit10, digit100;

assign digit_sel = ~digit_selected;
assign digit1 = ~digit_selected[2];
assign digit10 = ~digit_selected[1];
assign digit100 = ~digit_selected[0];

assign AN = {5'b11111, digit100, digit10, digit1};

simpleCalc calculator(
.X(X),
.Y(Y),
.op_sel(op_sel),
.result(calculator_out),
.carry_out(carryout),
.overflow(overflow)
);

DoubleDabble bin2bcd(
.bin(calculator_out),
.bcd(bcd_out)
);

hex2sseg hex_converter1(
.hex(bcd_out[3:0]),
.sseg(sseg_1)
);

hex2sseg hex_converter10(
.hex(bcd_out[7:4]),
.sseg(sseg_10)
);

hex2sseg hex_converter100(
.hex(bcd_out[11:7]),
.sseg(sseg_100)
);

decoder_generic #(.N(2)) dig_decoder(
.w(dig_ctrl),
.en(1'b1),
.y(digit_selected)
);

mux_4x1_nbit #(.N(7)) sseg_mux(
.w0(7'b1111111),
.w1(sseg_1),
.w2(sseg_10),
.w3(sseg_100),
.s(dig_ctrl),
.f(sseg_out)
);

endmodule
