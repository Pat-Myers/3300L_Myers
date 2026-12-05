`timescale 1ns / 1ps

module synch_rom(
    input clk,
    input [7:0] addr,
    output reg [7:0] data
    );

    (*rom_style = "block"*) reg [7:0] rom [0:255];
    
    initial begin
    $readmemh("/home/pmyers/Documents/F26files/3300/Lab12_Morse2UART/Lab12_Morse2UART.srcs/sources_1/imports/sources_1/new/morse2ASCII_lut.mem", rom);
    $display("%m ROM init: rom[20]=%02h rom[40]=%02h rom[E0]=%02h",
             rom[8'h20], rom[8'h40], rom[8'hE0]);
    end
    always @(posedge clk)
    begin
        data <= rom[addr];
    end    
endmodule
