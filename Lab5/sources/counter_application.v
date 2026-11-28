`timescale 1ns / 1ps

module counter_application(
input clk, up, down, load, resetn,
input [7:0] data,
output [6:0] sseg_out,
output [7:0] dig_sel,
output dp_ctrl
);

wire up_db, down_db, load_db, resetn_db;
reg up_down_tristate;
wire [3:0] bcd_1, bcd_10, bcd_100;
reg [5:0] digit_1, digit_10, digit_100;
wire [7:0] udl_output;

button up_debounce(clk, up, up_db);
button down_debounce(clk, down, down_db);
button load_debounce(clk, load, load_db);
button resetn_debounce(clk, resetn, resetn_db);

udl_counter udl(
.clk(clk),
.reset_n(resetn),
.enable(1'b1),
.up(up_db),
.down(down_db),
.load(load_db),
.D(data),
.Q(udl_output)
);

DoubleDabble(
.bin(udl_output),
.bcd({bcd_100, bcd_10, bcd_1})
);

sseg_driver_m sseg_out_driver(
.clk(clk),
.reset(resetn),
.dp_ctrl(dp_ctrl),
.sseg_out(sseg_out),
.dig_sel(dig_sel),
.I0(6'b0_0000_0),
.I1(6'b0_0000_0),
.I2(6'b0_0000_0),
.I3(6'b0_0000_0),
.I4(6'b0_0000_0),
.I5(digit_100),
.I6(digit_10),
.I7(digit_1)
);

always @(*)
begin
    if (bcd_1 != 4'b0000)
    digit_1 = {1'b1, bcd_1, 1'b0};
    if (bcd_10 != 4'b0000)
    digit_10 = {1'b1, bcd_10, 1'b0};
    if (bcd_100 != 4'b0000)
    digit_100 = {1'b1, bcd_100, 1'b0};
    //if (up_db || down_db)
    //up_down_tristate = up_db;
    //else
    //up_down_tristate = 1'bz;
end

endmodule
