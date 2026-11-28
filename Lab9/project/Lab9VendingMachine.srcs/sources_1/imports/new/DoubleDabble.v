`timescale 1ns / 1ps

module DoubleDabble(bin, bcd);
input [7:0] bin;
output [11:0] bcd;
wire [3:0] rip0, rip1, rip2, rip3, rip4, rip5, rip6;

    assign bcd[11:10] = 2'b0;
    assign bcd[0] = bin[0];
add3 stage0({0, bin[7:5]}, rip0);
add3 stage1({rip0[2:0], bin[4]}, rip1);
add3 stage2({rip1[2:0], bin[3]}, rip2);
add3 stage3({rip2[2:0], bin[2]}, rip3);
add3 stage4({rip3[2:0], bin[1]}, rip4);
    assign bcd[4:1] = rip4;
add3 stage5({1'b0, rip0[3], rip1[3], rip2[3]}, rip5);
add3 stage6({rip5[2:0], rip3[3]}, rip6);
    assign bcd[9] = rip5[3];
    assign bcd[8:5] = rip6;

endmodule
