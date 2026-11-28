`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module sseg_driver #(parameter n = 3)(
input DP_ctrl, clk, resetn,
output [6:0] ssegout,
output [7:0]AN,
output DP
);

wire [7:0]an;
wire [n:0] num;
wire [n-1:0] active_digit;
wire done, clk_div;

timer_parameter timer(
.clk(clk),
.reset_n(resetn),
.enable(1'b1),
.Q(),
.done(done)
);


timer_parameter #(.FINAL_VALUE(7)) segment_selector(
.clk(clk),
.reset_n(resetn),
.enable(done),
.Q(active_digit),
.done()
);

assign DP = ~DP_ctrl;
assign num = {1'b0, active_digit};
assign AN = (an ^ 8'b11111111);

decoder_generic DG(
.w(active_digit),
.en(1'b1),
.y(an)
);

hex2sseg ssegdriver(
.hex(num),
.sseg(ssegout)
);

endmodule
