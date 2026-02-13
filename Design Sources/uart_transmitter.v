`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.02.2026 18:55:09
// Design Name: 
// Module Name: uart_transmitter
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


module uart_transmitter(
    input clk,
    input write_en,
    input enable, 
    input rst,
    input [7:0] data_in,
    output reg tx,
    output busy
    );
    
    parameter IDLE  = 2'b00;
    parameter START = 2'b01;
    parameter DATA  = 2'b10;
    parameter STOP  = 2'b11;
    
    reg [7:0] data;
    reg [2:0] bitpos;
    reg [1:0] state;
    
    always @(posedge clk) begin
        if (rst) begin
            state   <= IDLE;
            tx      <= 1'b1;   // idle line high
            bitpos  <= 3'd0;
            data    <= 8'd0;
        end else begin
            
            case(state)
                
                IDLE: begin
                    tx <= 1'b1;
                    if(write_en) begin
                        state  <= START;
                        data   <= data_in;
                        bitpos <= 3'd0;
                    end
                end
                
                START: begin
                    if(enable) begin
                        tx    <= 1'b0;   // start bit
                        state <= DATA;
                    end
                end
                
                DATA: begin
                    if(enable) begin
                        tx <= data[bitpos];
                        
                        if(bitpos == 3'd7)
                            state <= STOP;
                        else
                            bitpos <= bitpos + 1;
                    end
                end
                
                STOP: begin
                    if(enable) begin
                        tx    <= 1'b1;   // stop bit
                        state <= IDLE;
                    end
                end
                
                default: begin
                    state <= IDLE;
                end
                
            endcase
        end
    end
    
    assign busy = (state != IDLE);

endmodule
