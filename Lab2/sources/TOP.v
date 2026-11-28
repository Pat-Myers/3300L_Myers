`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/17/2026 12:51:43 PM
// Design Name: 
// Module Name: TOP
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


module TOP(X, Y, op_sel, bcdResult, Cout, Overflow, sign);
input [1:0] op_sel;
input [3:0] X, Y;
output [11:0] bcdResult;
output Cout;
output Overflow;
output reg sign;
wire [7:0] binResult; 
reg [7:0] binBuffer;

simpleCalc Calc(X, Y, op_sel, binResult, Cout, Overflow);

DoubleDabble bin2bcd(binBuffer, bcdResult);


always @(X, Y, op_sel)
begin
    if (op_sel[0] == 1'b1)
    begin
        if (binResult[3] == 1'b1)
        begin
            sign = 1'b1;
            binBuffer = {4'b0000, (~binResult[3:0] + 4'b0001)};
        end
        else
        begin
            sign = 1'b0;
            binBuffer = binResult;
        end
    end
    else 
    begin
        sign = 1'b0;
        binBuffer = binResult;
    end
end
endmodule
