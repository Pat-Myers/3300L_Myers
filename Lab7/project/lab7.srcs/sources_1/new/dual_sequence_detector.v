`timescale 1ns / 1ps

module dual_sequence_detector(
    input clk, resetn, x, 
    output reg y
    );

    reg [2:0] current_state, next_state;
    reg y_next;
    
    always @(*) begin
        next_state = 3'b000;
        y_next = 1'b0;
    
        case (current_state)
            0: next_state = x ? 3'b100 : 3'b001;
            1: next_state = x ? 3'b010 : 3'b001;
    
            2: begin
                next_state = x ? 3'b100 : 3'b011;
                y_next = ~x;
            end
    
            3: next_state = x ? 3'b010 : 3'b101;
            4: next_state = x ? 3'b100 : 3'b011;
    
            5: begin
                next_state = x ? 3'b010 : 3'b001;
                y_next = x;
            end
    
            default: begin
                next_state = 3'b000;
                y_next = 1'b0;
            end
        endcase
    end
    
    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            current_state = 3'b000;
            y = 1'b0;
        end
        else begin
            current_state <= next_state;
            y <= y_next;
        end
    end     

endmodule
