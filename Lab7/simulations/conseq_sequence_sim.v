`timescale 1ns / 1ps

module conseq_sequence_sim;

reg clk, resetn, x;
wire y;

conseq_sequence uut(clk, resetn, x, y);

initial begin
    clk = 1'b0;
    forever begin
    #5 clk = ~clk;
    end
end

initial begin
    resetn = 0; x = 0;
    #10 resetn = 1;
    #10 x = 0;
    #30 x = 1;
    #50 x = 0;
    #10 x = 1;
    #10 x = 0;
end
endmodule
