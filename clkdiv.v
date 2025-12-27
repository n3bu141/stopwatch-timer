`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/18/2025 03:01:17 PM
// Design Name: 
// Module Name: clkdiv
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


module clkdiv(
    input clk,
    input reset,
    output clk_out
    );
    
    reg [26:0] COUNT = 1'b0;
    
    assign clk_out = COUNT[26];
    
    always @(posedge clk) begin
        $display("Count: %b", COUNT);

        if (reset)
            COUNT = 0;
        else
            COUNT = COUNT + 1;
    end
endmodule
