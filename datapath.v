`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2025 05:19:59 PM
// Design Name: 
// Module Name: datapath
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


module datapath(
    input [15:0] load,
    input [1:0] X,
    input clk,
    output [15:0] out
    );
    
    reg [3:0] outreg3, outreg2, outreg1, outreg0;
    
    assign out = {outreg3, outreg2, outreg1, outreg0};
    always @(posedge clk) begin
        case(X)
            2'b00: begin
                outreg0 <= load[3:0];
                outreg1 <= load[7:4];
                outreg2 <= load[11:8];
                outreg3 <= load[15:12];
            end
            2'b01: begin
                if(outreg0 != 9 || outreg1 != 9 || outreg2 != 9 || outreg3 != 9) begin
                    if(outreg0 == 9) begin
                        if(outreg1 == 9) begin
                            if(outreg2 == 9) begin
                                outreg3 <= outreg3 + 1;
                                outreg2 <= 0;
                            end
                            else outreg2 <= outreg2 + 1;
                            outreg1 <= 0;
                        end
                        else outreg1 <= outreg1 + 1;
                        outreg0 <= 0;
                    end
                    else outreg0 <= outreg0 + 1;
                end
            end
            2'b10: begin
                if(outreg0 != 0 || outreg1 != 0 || outreg2 != 0 || outreg3 != 0) begin
                    if(outreg0 == 0) begin
                        if(outreg1 == 0) begin
                            if(outreg2 == 0) begin
                                outreg3 <= outreg3 - 1;
                                outreg2 <= 9;
                            end
                            else outreg2 <= outreg2 - 1;
                            outreg1 <= 9;
                        end
                        else outreg1 <= outreg1 - 1;
                        outreg0 <= 9;
                    end
                    else outreg0 <= outreg0 - 1;
                end
            end
        endcase
    end
    
endmodule
