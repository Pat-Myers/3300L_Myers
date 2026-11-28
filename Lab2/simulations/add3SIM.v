`timescale 1ns / 1ps

module add3SIM;
reg [3:0] in;
wire[3:0] out;

add3 uut(in, out);

initial begin
    in = 0;
 #1 in = 1;
 #1 in = 2;
 #1 in = 3;
 #1 in = 4;
 #1 in = 5;
 #1 in = 6;
 #1 in = 7;
 #1 in = 8;
 #1 in = 9;
 #1 in = 10;
end
endmodule
