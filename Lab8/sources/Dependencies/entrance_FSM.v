`timescale 1ns / 1ps

module entrance_FSM(
    input clk, resetn, sin, sout,
    output reg entered
    );
    
    reg [2:0] current_state, next_state;
    
    localparam [2:0] 
    s0 = 3'b000,
    s1 = 3'b001,
    s2 = 3'b010,
    s3 = 3'b011,
    s4 = 3'b100;
    
    always @*
    begin
    next_state = s0;
    entered = 1'b0;
        case (current_state)
            s0 : begin
                    if ({sout, sin} == 2'b10)
                        next_state = s1;
                    else
                        next_state = s0;                
                end 
            s1 : begin
                    if ({sout, sin} == 2'b11)
                        next_state = s2;
                    else if ({sout, sin} ==2'b10)
                        next_state = s1;
                    else
                        next_state = s0;
                 end 
            s2 : begin
                    if ({sout, sin} == 2'b01)
                        next_state = s3;
                    else if ({sout, sin} == 2'b11)
                        next_state = s2;
                    else
                        next_state = s0;
                 end
            s3 : begin
                    if ({sout, sin} == 2'b00)
                        next_state = s4;
                    else if ({sout, sin} == 2'b01)
                        next_state = s3;
                    else
                        next_state = s0;
                 end
            s4 : begin
                    next_state = s0;
                    entered = 1'b1;
                 end
            default : begin
                        next_state = s0;
                        //entered = 1'b0;
                      end
        endcase
    end
    
    always @(posedge clk or negedge resetn)
    begin
        if (!resetn)
        begin
            current_state = s0;
            //entered = 1'b0;
        end
        else
        current_state <= next_state;
    end
endmodule
