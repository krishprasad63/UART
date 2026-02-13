`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.02.2026 18:57:07
// Design Name: 
// Module Name: uart_receiver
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


module uart_receiver(
    input clk,
    input rst,
    input rx,
    input ready_clr,
    input clk_enable,          // 16x baud enable (1 clock pulse)
    output reg ready,
    output reg [7:0] data_out
    );

    parameter IDLE  = 2'b00;
    parameter START = 2'b01;
    parameter DATA  = 2'b10;
    parameter STOP  = 2'b11;

    reg [1:0] state;
    reg [3:0] sample;          
    reg [2:0] index;           
    reg [7:0] temp_reg;

    always @(posedge clk) begin
        if (rst) begin
            state     <= IDLE;
            sample    <= 4'd0;
            index     <= 3'd0;
            temp_reg  <= 8'd0;
            data_out  <= 8'd0;
            ready     <= 1'b0;
        end
        else begin

            // Clear ready flag
            if (ready_clr)
                ready <= 1'b0;

            if (clk_enable) begin
                case (state)

                // IDLE : Wait for falling edge (start detection)
                
                IDLE: begin
                    sample <= 0;

                    if (rx == 1'b0) begin
                        state  <= START;
                        sample <= 0;
                    end
                end

                // START : Validate start bit at mid-sample
                
                START: begin
                    sample <= sample + 1;

                    if (sample == 4'd7) begin
                        if (rx == 1'b0) begin
                            sample <= 0;
                            index  <= 0;
                            state  <= DATA;
                        end
                        else begin
                            state <= IDLE;   // false start
                        end
                    end
                end

                // DATA : Receive 8 bits (LSB first)
                
                DATA: begin
                    sample <= sample + 1;

                    if (sample == 4'd7) begin
                        temp_reg[index] <= rx;
                    end

                    if (sample == 4'd15) begin
                        sample <= 0;

                        if (index == 3'd7)
                            state <= STOP;
                        else
                            index <= index + 1;
                    end
                end

                // STOP : Validate stop bit
                
                STOP: begin
                    sample <= sample + 1;

                    if (sample == 4'd15) begin
                        state <= IDLE;
                        sample <= 0;

                        if (rx == 1'b1) begin
                            data_out <= temp_reg;
                            ready    <= 1'b1;
                        end
                        
                    end
                end

                default: state <= IDLE;

                endcase
            end
        end
    end

endmodule

