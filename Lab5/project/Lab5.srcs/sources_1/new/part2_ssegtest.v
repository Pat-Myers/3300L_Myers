`timescale 1ns / 1ps

module part2_ssegtest(
input reset, clk, 
output [6:0] sseg_out,
output [7:0] dig_sel,
output dp_ctrl
);

    wire [5:0] I0, I1, I2, I3, I4, I5, I6, I7;
    
    assign I0 = 6'b1_0000_0;
    assign I1 = 6'b1_1000_0;
    assign I2 = 6'b1_0101_0;
    assign I3 = 6'b0_1111_0;
    assign I4 = 6'b1_1111_0;
    assign I5 = 6'b0_1111_1;
    assign I6 = 6'b1_0110_1;
    assign I7 = 6'b1_0111_0;

    sseg_driver_m uut(
    .clk(clk),
    .reset(reset),
    .dp_ctrl(dp_ctrl),
    .sseg_out(sseg_out),
    .dig_sel(dig_sel),
    .I0(I0),
    .I1(I1),
    .I2(I2),
    .I3(I3),
    .I4(I4),
    .I5(I5),
    .I6(I6),
    .I7(I7)
    );

endmodule
