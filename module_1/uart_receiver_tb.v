`timescale 1ns/1ps
module uart_receiver_tb;
    localparam CLK_PERIOD  = 40;
    localparam CLK_PER_BIT = 217;
    localparam BIT_TIME    = CLK_PERIOD * CLK_PER_BIT;

    reg clk;
    reg rst_n;
    reg serial_in;
    wire [7:0] data_out;
    wire data_ready;
    reg [2:0] rx_count;

    uart_receiver #(.CLK_PER_BIT(CLK_PER_BIT)) uut (
       .clk(clk),
       .rst_n(rst_n),
       .serial_in(serial_in),
       .data_out(data_out),
       .data_ready(data_ready)
    );

    always #(CLK_PERIOD/2) clk = ~clk;

    task send_uart_frame(input [7:0] payload);
        integer i;
        begin
            serial_in = 1'b0;          // Start bit
            #(BIT_TIME);
            for (i = 0; i < 8; i = i + 1) begin
                serial_in = payload[i]; // Data bits (blocking)
                #(BIT_TIME);
            end
            serial_in = 1'b1;          // Stop bit
            #(BIT_TIME);               // Wait for stop bit duration
        end
    endtask

    always @(posedge clk) begin
        if (data_ready) begin
            rx_count = rx_count + 1'b1;
            $display("Rx[%0d] @ %0t ns = %h", rx_count, $time, data_out);
        end
    end

    initial begin
        clk = 0;
        rst_n = 1'b0;
        serial_in = 1'b1;
        rx_count = 0; 

        #(10*CLK_PERIOD);
        rst_n = 1'b1;                  // Release reset (was rx_count = 1)
        #(5*CLK_PERIOD);

        send_uart_frame(8'h3C);
        send_uart_frame(8'h2F);

        #(5*BIT_TIME);
        $display("Final data_out = %h", data_out);
        if (rx_count == 2)
            $display("PASS: 2 bytes received");
        else
            $display("FAIL: expect 2 bytes to be received, received are %0d", rx_count);

        #(5*CLK_PERIOD);
        $finish;
    end
endmodule
