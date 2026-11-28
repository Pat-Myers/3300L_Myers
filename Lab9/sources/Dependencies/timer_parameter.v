`timescale 1ns / 1ps

module timer_parameter #(
    parameter FINAL_VALUE = 180000,
    parameter BITS = $clog2(FINAL_VALUE)
)(
    input clk,
    input reset_n,
    input enable,
    output [BITS-1:0] Q,
    output reg done
);

    reg [BITS-1:0] Q_reg;

    assign Q = Q_reg;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            Q_reg <= 0;
            done  <= 1'b0;
        end
        else begin
            done <= 1'b0;

            if (enable) begin
                if (Q_reg == FINAL_VALUE) begin
                    Q_reg <= 0;
                    done  <= 1'b1;
                end
                else begin
                    Q_reg <= Q_reg + 1'b1;
                end
            end
        end
    end

endmodule