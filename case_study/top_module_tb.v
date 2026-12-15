`timescale 1ns/1ns

module top_module_tb;
    reg clk = 0;
    reg rst = 1;
    reg en_global = 0;
    reg [1:0] sel = 2'd0;

    wire [2:0] count;
    wire max_vote;

    // 10ns clock period (100 MHz)
    always #5 clk = ~clk;

    // Instantiate the Design Under Test (DUT)
    top_module dut (
        .clk(clk),
        .rst(rst),
        .en_global(en_global),
        .sel(sel),
        .count(count),
        .max_vote(max_vote)
    );

    initial begin
        // Waveform dump setup
        $dumpfile("top_module.vcd");
        $dumpvars(0, top_module_tb);

        // Print signal changes to terminal
        $monitor("Time=%0t ns | rst=%b en=%b sel=%d | count=%d max_vote=%b",
                 $time, rst, en_global, sel, count, max_vote);

        // 1. Hold Reset initially
        rst = 1; en_global = 0; sel = 2'd0;
        #20;

        // 2. Release Reset, but keep en_global = 0 (count must stay 0)
        rst = 0;
        sel = 2'd1;
        #20;

        // 3. Enable voting and cycle through all 4 voters (0, 1, 2, 3)
        en_global = 1;
        sel = 2'd0; #10;
        sel = 2'd1; #10;
        sel = 2'd2; #10;
        sel = 2'd3; #10;

        // 4. Hold at max votes for 2 extra cycles to verify stability
        #20;

        // 5. Disable en_global while votes are latched
        en_global = 0;
        #20;

        // 6. Trigger Reset to clear all votes and max_vote
        rst = 1;
        #20;

        // 7. Release Reset and cast 1 more vote to verify recovery
        rst = 0; en_global = 1; sel = 2'd2;
        #20;

        $display("Simulation completed successfully.");
        $finish;
    end
endmodule
