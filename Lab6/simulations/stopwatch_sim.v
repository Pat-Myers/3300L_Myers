`timescale 1ns / 1ps

module stopwatch_sim;

reg resetn, clk, start_stop;
wire [6:0] sseg_out;
wire [7:0] dig_sel;
wire dp_ctrl;

Stopwatch uut(
.resetn(resetn),
.clk(clk),
.startStop(start_stop),
.sseg_out(sseg_out),
.dig_sel(dig_sel),
.dp_ctrl(dp_ctrl)
);

always begin
    #5 clk = ~clk; 
end

initial begin
    clk = 1'b0; resetn = 1'b0; start_stop = 1'b0;
    #20 resetn = 1'b1;
    #20 start_stop = 1'b1;
    #20 start_stop = 1'b0;
    #2000000000;
    $finish;
end

initial begin
    $monitor(
        "Time=%0t | current_minute=%0d | current_second=%0d | current_hundredth=%0d",
        $time,
        uut.minute_current,
        uut.second_current,
        uut.hundredth_current
        );
end

endmodule
