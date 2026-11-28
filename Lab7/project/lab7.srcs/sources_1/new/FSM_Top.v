`timescale 1ns / 1ps

module FSM_Top(
    input clk, resetn, x1, x2,
    output y1, y2
    );
    
    dual_sequence_detector sequencer(clk, resetn, x1, y1);
    even_odd_conseq00 odd_detector(clk, resetn, x2, y2);
    
endmodule
