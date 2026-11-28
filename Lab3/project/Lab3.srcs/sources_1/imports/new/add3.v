`timescale 1ns / 1ps

module add3(A, S);
input [3:0] A;
output reg [3:0] S;

always @(A)
begin
    if (A < 5)
    S = A;
    else
    S = A + 3;
end
endmodule
