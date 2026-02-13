`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.02.2026 19:00:05
// Design Name: 
// Module Name: uart_top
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


module uart_top(
    input  clk,
    input  rst,
    input  write_en,
    input  ready_clr,
    input  [7:0] data_in,
    output ready,
    output busy,
    output [7:0] data_out
    );

    // Baud enables
    wire tx_clk_en;
    wire rx_clk_en;

    wire tx_serial;


    // Baud Generator
    
    uart_baud ubg (
        .clk(clk),
        .rst(rst),
        .tx_en(tx_clk_en),
        .rx_en(rx_clk_en)
    );


    // UART Transmitter
    
    uart_transmitter ut (
        .clk(clk),
        .rst(rst),
        .write_en(write_en),
        .enable(tx_clk_en),
        .data_in(data_in),
        .tx(tx_serial),
        .busy(busy)
    );


    // UART Receiver
    
    uart_receiver ur (
        .clk(clk),
        .rst(rst),
        .rx(tx_serial),          // internal loopback
        .clk_enable(rx_clk_en),
        .ready_clr(ready_clr),
        .ready(ready),
        .data_out(data_out)
    );

endmodule

