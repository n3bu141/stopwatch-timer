`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2025 07:17:05 PM
// Design Name: 
// Module Name: controller_state_machine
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


module controller_state_machine(
    input [15:0] outreg,
    input S,
    input R,
    input [1:0] M,
    input [7:0] L,
    input clk,
    output reg [1:0] X,
    output reg [15:0] load
    );
    
    reg [2:0] next_state = 3'b000;
    reg [2:0] cur_state = 3'b000;
    reg cur_S = 1'b0;
    reg re_S = 1'b0;
    
    always @*  begin
        case(cur_state)
            3'b000: begin
                if(M == 2'b00) next_state = 3'b001;
                else if(M == 2'b01) next_state = 3'b010;
                else if(M[1]) next_state = 3'b011;
                else next_state = 3'b000;
            end
            3'b001: begin
                if(re_S) next_state = 3'b100;
                else if(M == 2'b01) next_state = 3'b010;
                else if(M[1]) next_state = 3'b011;
                else next_state = 3'b001; 
            end
            3'b010: begin
                if(re_S) next_state = 3'b101;
                else if(M == 2'b00) next_state = 3'b001;
                else if(M[1]) next_state = 3'b011;
                else next_state = 3'b010;
            end
            3'b011: begin
                if(re_S) begin
                    if(M[0]) next_state = 3'b101;
                    else next_state = 3'b100;
                end
                else if(M == 2'b00) next_state = 3'b001;
                else if(M == 2'b01) next_state = 3'b010;
                else next_state = 3'b011;
            end
            3'b100: begin
                if(R) next_state = 3'b000;
                else if(re_S || outreg == 16'b1001100110011001) next_state = 3'b110;
                else if(M[0]) next_state = 3'b101;
                else next_state = 3'b100;
            end
            3'b101: begin
                if(R) next_state = 3'b000; 
                else if(re_S || outreg == 16'b0) next_state = 3'b111;    
                else if(!M[0]) next_state = 3'b100;
                else next_state = 3'b101;
            end
            3'b110: begin
                if(R) next_state = 3'b000;
                else if(re_S) next_state = 3'b100;
                else if(!re_S || outreg == 16'b1001100110011001) next_state = 3'b110;
                else if(M[0]) next_state = 3'b111;
                else next_state = 3'b110;
            end
            3'b111: begin
                if(re_S) next_state = 3'b101;
                else if(R) next_state = 3'b000;
                else if(!re_S || outreg == 16'b0) next_state = 3'b111;
                else if(!M[0]) next_state = 3'b110;
                else next_state = 3'b111;
            end
         endcase
    end
    
    always @* begin
        X = 2'b11;
        load = 16'b0;
        case(cur_state)
            3'b000: begin
                X = 2'b11;
            end
            3'b001: begin
                X = 2'b00;
                load = 16'b0;
            end
            3'b010: begin
                X = 2'b00;
                load = 16'b1001100110011001;
            end
            3'b011: begin
                X = 2'b00;
                load[15:12] = (L[7:4] > 9) ? 9 : L[7:4];
                load[11:8] = (L[3:0] > 9) ? 9 : L[3:0];
                load[7:0] = 8'b0;
            end
            3'b100: begin
                X = 2'b01;
            end
            3'b101: begin
                X = 2'b10;
            end
            3'b110: begin
                X = 2'b11;
            end
            3'b111: begin
                X = 2'b11;
            end
            default: begin
                X = 2'b11;
                load = 16'b0;
            end
         endcase
    end
    
    always @(posedge clk) begin
        if(S && !cur_S) begin
            re_S <= 1'b1;
            cur_S <= 1'b1;
        end
        else if(!S && cur_S) begin
            re_S <= 1'b0;
            cur_S <= 1'b0;
        end
        else re_S <= 1'b0;
        
        cur_state <= next_state;
    end
endmodule
