`timescale 1ns / 1ps

module mux8b_2to1(
input [7:0] d0, d1,
input sel,
output reg [7:0] d_out
);

    always @(*)
    begin
        case(sel)
            1'b0: d_out = d0;
            1'b1: d_out = d1;
            default: d_out = 8'b0000_0000;
        endcase
    end
endmodule