`timescale 1ns / 1ps

module FSM_Sim;

    reg clk, resetn, x1, x2;
    wire y1, y2;

    FSM_Top uut(clk, resetn, x1, x2, y1, y2);
    
    initial begin
        clk = 1'b0;
        forever begin
           #5 clk = ~clk;
        end
    end
    
    initial begin
        resetn = 0; x1 = 0; x2 = 0;
        #10 resetn = 1;
        #20 x1 = 0; x2 = 0;
        #10 x1 = 1; x2 = 1;
        #10 x1 = 0;
        #10 x1 = 0;
        #10 x1 = 1;
        #10 x1 = 0;
        #10 x1 = 1;
        #10 x2 = 0;
    end 
endmodule
