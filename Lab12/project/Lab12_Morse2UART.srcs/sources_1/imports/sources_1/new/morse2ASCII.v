`timescale 1ns / 1ps

module morse2ASCII(
    input clk, resetn, button,
    output usb_TX,
    output [2:0] debug_count
    //output [7:0] dig_sel,
    //output [6:0] sseg_out,
    //output dp_ctrl
    );
    
    wire word_gap_delayed, word_gap, letter_gap;
    wire [4:0] symbol;
    wire [2:0] symbol_count;
    wire [7:0] bROM_address;
    wire [7:0] bROM_data;
    //wire [7:0] FIFO_out;
    wire full;
    //wire FIFO_advance_edged;
    
    morse_decoder button2morse(
        .clk(clk),
        .resetn(resetn),
        .B(button),
        .dig_sel(),
        .sseg_out(),
        .dp_ctrl(),
        .word_done(word_gap),
        .w_done_delayed(word_gap_delayed),
        .letter_done(letter_gap),
        .symbol_out(symbol),
        .symbol_count_out(symbol_count)
    );
    
    assign debug_count = symbol_count;
    /*button FIFO_advance_pedge(
    .clk(clk),
    .reset_n(resetn),
    .noisy(FIFO_advance),
    .p_edge(FIFO_advance_edged)
    );
    */
    
    mux8b_2to1 morse_address_generator(
        .d0({symbol_count, symbol}),//symbol
        .d1(8'b1110_0000),//space
        .d_out(bROM_address),
        .sel(word_gap)
    );
    
    synch_rom morse_ascii_lut(
        .clk(clk),
        .addr(bROM_address),
        .data(bROM_data)
    );
    
    /*fifo_generator_0 FIFO_buffer (
          .clk(clk), // input wire clk
          .srst(~resetn), // input wire srst
          .din(bROM_data), // input wire [7:0] din
          .wr_en(~FIFO_full & (letter_gap | word_gap | word_gap_delayed)), // input wire wr_en
          .rd_en(FIFO_advance_edged), // input wire rd_en
          .dout(FIFO_out), // output wire [7:0] dout
          .full(FIFO_full), // output wire full
          .empty(empty_flag) // output wire empty
    );
    
    sseg_driver_m display_driver(
        .clk(clk),
        .reset(resetn),
        .sseg_out(sseg_out),
        .dig_sel(dig_sel),
        .dp_ctrl(dp_ctrl),
        .I0({4'b1_000, FIFO_out[7], 1'b0}),
        .I1({4'b1_000, FIFO_out[6], 1'b0}),
        .I2({4'b1_000, FIFO_out[5], 1'b0}),
        .I3({4'b1_000, FIFO_out[4], 1'b0}),
        .I4({4'b1_000, FIFO_out[3], 1'b0}),
        .I5({4'b1_000, FIFO_out[2], 1'b0}),
        .I6({4'b1_000, FIFO_out[1], 1'b0}),
        .I7({4'b1_000, FIFO_out[0], 1'b0})
    );*/
    
    uart transmitter(
    .clk(clk),
    .reset_n(resetn),
    .rd_uart(1'b0),
    .w_data(bROM_data),
    .wr_uart(~full & (letter_gap| word_gap | word_gap_delayed)),
    .TIMER_FINAL_VALUE(10'd650),
    .tx_full(full),
    .tx(usb_TX)
    );
endmodule
