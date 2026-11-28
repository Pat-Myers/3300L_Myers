`timescale 1ns / 1ps

module Stopwatch(
input resetn, startStop, clk,
output [6:0] sseg_out,
output [7:0] dig_sel,
output dp_ctrl
);

wire resetn_db, startStop_db;
reg start_enable; //T register to decide whether we should continue counting or not
wire timer_scan, second_scan, minute_scan;
wire [7:0] hundredth_current, second_current, minute_current;
wire [11:0] hundredth_bcd, second_bcd, minute_bcd;

button resetn_debounce(
.clk(clk),
.in(resetn),
.out(resetn_db)
);

button startStop_debounce(
.clk(clk),
.in(startStop),
.out(startStop_db)
);

timer_parameter #(.FINAL_VALUE(1000000))hundredth_timer(
.clk(clk),
.reset_n(resetn),
.enable(start_enable),
.Q(),
.done(timer_scan)
);

timer_parameter #(.FINAL_VALUE(99), .BITS(8))hundredth_counter(
.clk(clk),
.reset_n(resetn),
.enable(timer_scan),
.Q(hundredth_current),
.done(second_scan)
);

timer_parameter #(.FINAL_VALUE(59), .BITS(8))second_counter(
.clk(clk),
.reset_n(resetn),
.enable(second_scan),
.Q(second_current),
.done(minute_scan)
);

timer_parameter #(.FINAL_VALUE(59), .BITS(8))minute_counter(
.clk(clk),
.reset_n(resetn),
.enable(minute_scan),
.Q(minute_current),
.done()
);

DoubleDabble hundredth_converter(
.bin(hundredth_current),
.bcd(hundredth_bcd)
);

DoubleDabble second_converter(
.bin(second_current),
.bcd(second_bcd)
);

DoubleDabble minute_converter(
.bin(minute_current),
.bcd(minute_bcd)
);

sseg_driver_m display_driver(
.clk(clk),
.reset(resetn),
.dp_ctrl(dp_ctrl),
.dig_sel(dig_sel),
.sseg_out(sseg_out),
.I0({1'b1, minute_bcd[7:4], 1'b0}),
.I1({1'b1, minute_bcd[3:0], 1'b1}),
.I2({1'b1, second_bcd[7:4], 1'b0}),
.I3({1'b1, second_bcd[3:0], 1'b1}),
.I4(6'b0_0000_0),
.I5(6'b0_0000_0),
.I6({1'b1, hundredth_bcd[7:4], 1'b0}),
.I7({1'b1, hundredth_bcd[3:0], 1'b0})
);

always @(posedge clk or negedge resetn)
begin
    if(!resetn)
        start_enable = 1'b0;
    else begin
        if (startStop_db)
        start_enable <= ~start_enable;
        else
        start_enable <= start_enable;
    end
end

endmodule
