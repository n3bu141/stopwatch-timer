`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2025 04:54:33 PM
// Design Name: 
// Module Name: main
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


module main(
    input clk,
    input S,
    input R,
    input [7:0] sw,
    input [1:0] M,
    output [3:0] an,
    output [6:0] sseg,
    output dp
    );
    
    wire disp_clk, fsm_clk;
    wire [6:0] in0, in1, in2, in3;
    wire [15:0] disp_val, load;
    wire [1:0] X;
    
    hexto7segment h0 (.x(disp_val[3:0]), .r(in0));
    hexto7segment h1 (.x(disp_val[7:4]), .r(in1));
    hexto7segment h2 (.x(disp_val[11:8]), .r(in2));
    hexto7segment h3 (.x(disp_val[15:12]), .r(in3));

    clkdiv100 c0(.clk(clk), .clk_out(fsm_clk));
    clkdiv1000 c1(.clk(clk), .clk_out(disp_clk));
    
    
    controller_state_machine fsm(disp_val, S, R, M, sw, fsm_clk, X, load);
    
    datapath path(load, X, fsm_clk, disp_val);
    
    time_mux_state_machine tmux(
        .clk (disp_clk),
        .in0 (in0),
        .in1 (in1),
        .in2 (in2),
        .in3 (in3),
        .an (an),
        .sseg (sseg),
        .dp (dp));
        
endmodule

