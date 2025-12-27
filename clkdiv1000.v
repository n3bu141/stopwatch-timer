`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2025 07:15:09 PM
// Design Name: 
// Module Name: clkdiv1000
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


module clkdiv1000(
    input clk,
    output clk_out
    );
    
    reg [9:0] COUNT = 1'b0;
    
    assign clk_out = COUNT[9];
    
    always @(posedge clk) begin
        COUNT = COUNT + 1;
    end
endmodule
