`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/16/2026 08:20:26 PM
// Design Name: 
// Module Name: DoubleDabbleSIM
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module DoubleDabbleSIM;
reg [7:0] binIn;
wire [11:0] bcdOut;

DoubleDabble uut(binIn, bcdOut);

initial begin
    binIn = 139;
 #1 binIn = 67;
 #1 binIn = 0;
 #1 binIn = 5;
 #1 binIn = 255;
end

endmodule
