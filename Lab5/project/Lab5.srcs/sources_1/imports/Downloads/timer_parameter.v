`timescale 1ns / 1ps

module timer_parameter
    #(parameter FINAL_VALUE = 180000,
    BITS = $clog2(FINAL_VALUE+1))(
    input clk,
    input reset_n,
    input enable,
    output [BITS - 1:0] Q, // we don't care about the value of the counter
    output done
    );
    
    reg [BITS - 1:0] Q_reg, Q_next;
    
    always @(posedge clk, negedge reset_n)
    begin
        if (~reset_n)
            Q_reg <= 'b0;
        else if(enable)
            Q_reg <= Q_next;
        else
            Q_reg <= Q_reg;
    end
    
    // Next state logic
    assign Q = Q_reg;
    assign done = Q_reg == FINAL_VALUE;

    always @(*)
        Q_next = done? 'b0: Q_reg + 1;
    
    
endmodule