`timescale 1ns / 1ps

module clk_divider(
input enable, clk, resetn,
output reg clk_divided
);

always @(posedge clk or negedge resetn)
begin
if (!resetn)
   clk_divided <= 1'b0;
else begin
   if (enable)
   clk_divided <= ~clk_divided;
   else
   clk_divided <= clk_divided;
   end
end
endmodule
