`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.02.2026 19:02:08
// Design Name: 
// Module Name: uart_top_tb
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


`timescale 1ns/1ps

module uart_top_tb;

    reg clk;
    reg rst;
    reg [7:0] data_in;
    reg wr_en;
    reg ready_clr;

    wire ready;
    wire busy;
    wire [7:0] data_out;


    // DUT
    
    uart_top dut (
        .clk(clk),
        .rst(rst),
        .write_en(wr_en),
        .ready_clr(ready_clr),
        .data_in(data_in),
        .ready(ready),
        .busy(busy),
        .data_out(data_out)
    );


    // Clock: 100 MHz
    
    initial clk = 0;
    always #5 clk = ~clk;   // 10ns period


    // Tasks

    task send_byte(input [7:0] din);
    begin
        @(posedge clk);
        data_in <= din;
        wr_en   <= 1'b1;

        @(posedge clk);
        wr_en   <= 1'b0;

        // Wait for transmitter to start
        wait (busy);

        // Wait for transmission to complete
        wait (!busy);
    end
    endtask


    task clear_ready_flag;
    begin
        @(posedge clk);
        ready_clr <= 1'b1;

        @(posedge clk);
        ready_clr <= 1'b0;
    end
    endtask

    
    
    initial begin

        // Initialize
        rst        = 1'b1;   // active-high reset
        wr_en      = 1'b0;
        ready_clr  = 1'b0;
        data_in    = 8'd0;

        // Hold reset
        repeat (5) @(posedge clk);
        rst = 1'b0;

        //--------------------------------------
        // Test 1
        //--------------------------------------
        send_byte(8'h41);     // 'A'

        wait (ready);
        $display("Received Data = %h", data_out);
        clear_ready_flag();

        //--------------------------------------
        // Test 2
        //--------------------------------------
        send_byte(8'h55);

        wait (ready);
        $display("Received Data = %h", data_out);
        clear_ready_flag();


        // Finish
        
        #1000000;   // allow time (UART is slow)
        $finish;

    end

endmodule
