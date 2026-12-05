`timescale 1ns / 1ps

module sseg_driver_m #(parameter N = 4)(
input [(N-1)+2:0]I0, I1, I2, I3, I4, I5, I6, I7,
input clk, reset,
output [6:0] sseg_out,
output [7:0] dig_sel,
output dp_ctrl
);
    
    wire scan;
    wire [2:0] uc;
    wire [5:0] data;
    wire [7:0] n_dig_sel;
    
    timer_parameter timer(
    .clk(clk),
    .reset_n(reset),
    .enable(1'b1),
    .clear(1'b0),
    .Q(),
    .done(scan)
    );
    
    timer_parameter #(.FINAL_VALUE(7)) up_counter3(
    .clk(clk),
    .reset_n(reset),
    .enable(scan),
    .clear(1'b0),
    .Q(uc),
    .done()
    );
    
    decoder_generic decoder(
    .w(uc),
    .en(data[5]),
    .y(n_dig_sel)
    );
    
    hex2sseg hex_converter(
    .hex(data[4:1]),
    .sseg(sseg_out)
    );
    
    mux6b_8to1 data_mux(
    .d0(I0),
    .d1(I1),
    .d2(I2),
    .d3(I3),
    .d4(I4),
    .d5(I5),
    .d6(I6),
    .d7(I7),
    .sel(uc),
    .d_out(data)
    );
    
    assign dp_ctrl = ~data[0];
    assign dig_sel = n_dig_sel ^ 8'b11111111;
    
endmodule
