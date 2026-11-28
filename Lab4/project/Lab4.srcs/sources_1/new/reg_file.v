`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/01/2026 01:21:24 PM
// Design Name: 
// Module Name: reg_file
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


module reg_file(address, data_w, we, add_sel, data_r, clk, an, sseg);
parameter N = 7;
parameter bits = 4;
input [(2**N)-1:0] address;
input [bits-1:0] data_w;
output [bits-1:0] data_r;
input we, clk, add_sel;

output [7:0] an;
output [6:0]sseg;
assign an = 8'b11111110;

wire we_db;
wire [2**N-1:0] word_select_w;
wire [2**N-1:0] word_select_r;
wire [(2**N)-1:0] address_w, address_r;
wire [bits-1:0] data_r_hex;

Mux #(.N(N)) add_mux_w(
.x(address),
.y(7'bz),
.s(add_sel),
.m(address_w)
);

Mux #(.N(N)) add_mux_r(
.x(7'bz),
.y(address),
.s(add_sel),
.m(address_r)
);

button we_debounce(
.clk(clk), 
.in(we),
.out(we_db)
);

decoder_generic #(.N(N)) decoder_w(address_w, we_db, word_select_w);
decoder_generic #(.N(N)) decoder_r(address_r, 1'b1, word_select_r);

genvar i; 
generate 
    for (i = 0; i < 2**N; i = i + 1) begin : row_gen
        wire [bits-1:0] q_out;
        simple_register_load  #(.N(bits)) register(
            .clk(clk),
            .load(word_select_w[i]),
            .I(data_w),
            .Q(q_out)
        );
        assign data_r = (word_select_r[i]) ? q_out:4'bzzzz;
        assign data_r_hex = (word_select_r[i]) ? q_out:4'bzzzz;
    end
endgenerate 

hex2sseg sseg_dec(data_r_hex, sseg);

endmodule
