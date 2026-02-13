`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.02.2026 18:58:30
// Design Name: 
// Module Name: uart_baud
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


module uart_baud(
    input  clk,
    input  rst,
    output reg tx_en,
    output reg rx_en    
    );

    parameter integer CLK_FREQ  = 100_000_000; // 100 MHz
    parameter integer BAUD_RATE = 9600;

    localparam integer DIV_TX = CLK_FREQ / BAUD_RATE;
    localparam integer DIV_RX = CLK_FREQ / (16 * BAUD_RATE);

    // Enough width for large divisors
    reg [31:0] counter_tx;
    reg [31:0] counter_rx;


    // TX baud enable
    
    always @(posedge clk) begin
        if (rst) begin
            counter_tx <= 0;
            tx_en      <= 1'b0;
        end
        else begin
            if (counter_tx == DIV_TX - 1) begin
                counter_tx <= 0;
                tx_en      <= 1'b1;   // 1 clock pulse
            end
            else begin
                counter_tx <= counter_tx + 1;
                tx_en      <= 1'b0;
            end
        end
    end
    

    // RX baud enable (16x oversampling)
    
    always @(posedge clk) begin
        if (rst) begin
            counter_rx <= 0;
            rx_en      <= 1'b0;
        end
        else begin
            if (counter_rx == DIV_RX - 1) begin
                counter_rx <= 0;
                rx_en      <= 1'b1;   // 1 clock pulse
            end
            else begin
                counter_rx <= counter_rx + 1;
                rx_en      <= 1'b0;
            end
        end
    end

endmodule

