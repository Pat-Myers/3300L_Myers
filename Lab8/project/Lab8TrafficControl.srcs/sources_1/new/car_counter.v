`timescale 1ns / 1ps

module car_counter(
    input clk, resetn, sout, sin,
    output [6:0] sseg_out,
    output [7:0] dig_sel,
    output dp_ctrl, button_checkA, button_checkB, enteredCheck, exitedCheck
    );
    
    wire soutdb, sindb;
    wire entered, exited;
    reg updown;
    reg counter_enable;
    wire [7:0] current_count;
    wire [11:0] current_count_bcd;
    
    assign button_checkA = sindb;
    assign button_checkB = soutdb;
    assign enteredCheck = entered;
    assign exitedCheck = exited;
    
    debouncer_delayed sout_db(clk, resetn, sout, soutdb);
    debouncer_delayed sin_db(clk, resetn, sin, sindb);
    
    entrance_FSM entered_detector(clk, resetn, sindb, soutdb, entered);
    exit_FSM exited_detector(clk, resetn, sindb, soutdb, exited);
    
    udl_counter car_counter(clk, resetn, entered||exited , entered, 1'b0, 4'b0000, current_count);
    
    DoubleDabble bin2bcd(current_count, current_count_bcd);
    
    sseg_driver_m display_driver(
    .clk(clk),
    .reset(resetn),
    .sseg_out(sseg_out),
    .dig_sel(dig_sel),
    .dp_ctrl(dp_ctrl),
    .I0(6'b0_0000_0),
    .I1(6'b0_0000_0),
    .I2(6'b0_0000_0),
    .I3(6'b0_0000_0),
    .I4(6'b0_0000_0),
    .I5({1'b1, current_count_bcd[11:8], 1'b0}),
    .I6({1'b1, current_count_bcd[7:4], 1'b0}),
    .I7({1'b1, current_count_bcd[3:0], 1'b0})
    );
    
endmodule
