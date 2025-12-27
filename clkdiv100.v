`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2025 07:16:51 PM
// Design Name: 
// Module Name: clkdiv100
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


module clkdiv100(
    input clk,
    output reg clk_out
    );
    
    reg [19:0] COUNT;   
    
    always @(posedge clk) begin
        if (COUNT == 20'd499_999) begin
            COUNT <= 0;
            clk_out <= ~clk_out;
        end 
        else begin
            COUNT <= COUNT + 1;
        end
    end

endmodule
