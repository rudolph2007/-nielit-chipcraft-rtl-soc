`timescale 1ns/1ns
module apb_timer_tb;

    reg         PCLK;
    reg         PRESETn;
    reg         PSEL;
    reg         PENABLE;
    reg         PWRITE;
    reg  [7:0]  PADDR;
    reg  [31:0] PWDATA;
    wire [31:0] PRDATA;
    wire        timer_done;

    apb_timer dut (
        .PCLK       (PCLK),
        .PRESETn    (PRESETn),
        .PSEL       (PSEL),
        .PENABLE    (PENABLE),
        .PWRITE     (PWRITE),
        .PADDR      (PADDR),
        .PWDATA     (PWDATA),
        .PRDATA     (PRDATA),
        .timer_done (timer_done)
    );

    // 100 MHz clock (10 ns period)
    initial PCLK = 0;
    always #5 PCLK = ~PCLK;

    always @(posedge timer_done)
        $display("Time=%0t : TIMER DONE", $time);

    // APB Write Task (Setup -> Access -> Idle)
    task apb_write(input [7:0] addr, input [31:0] data);
    begin
        @(posedge PCLK);
        PSEL    <= 1'b1;
        PWRITE  <= 1'b1;
        PENABLE <= 1'b0;
        PADDR   <= addr;
        PWDATA  <= data;

        @(posedge PCLK);
        PENABLE <= 1'b1;

        @(posedge PCLK);
        PSEL    <= 1'b0;
        PENABLE <= 1'b0;
        PWRITE  <= 1'b0;
    end
    endtask

    // APB Read Task (Samples PRDATA during Access phase)
    task apb_read(input [7:0] addr);
    begin
        @(posedge PCLK);
        PSEL    <= 1'b1;
        PWRITE  <= 1'b0;
        PENABLE <= 1'b0;
        PADDR   <= addr;

        @(posedge PCLK);
        PENABLE <= 1'b1;

        // Sample just before the Access phase clock edge ends
        #1;
        $display("Time=%0t : Read[0x%0h] = %0d", $time, addr, PRDATA);

        @(posedge PCLK);
        PENABLE <= 1'b0;
        PSEL    <= 1'b0;
    end
    endtask

    initial begin
        $dumpfile("apb_timer.vcd");
        $dumpvars(0, apb_timer_tb);

        // 1. Initialize all signals and assert active-low reset
        PRESETn = 1'b0;
        PSEL    = 1'b0;
        PENABLE = 1'b0;
        PWRITE  = 1'b0;
        PADDR   = 8'h00;
        PWDATA  = 32'h0;

        // 2. Hold reset for 2 clock cycles, then release
        repeat (2) @(posedge PCLK);
        PRESETn = 1'b1;

        // 3. Run 1: Load 5 and start timer
        apb_write(8'h00, 32'd5);
        apb_write(8'h04, 32'd1);
        #80;
        apb_read(8'h08); // Expect 1

        // 4. Run 2: Load 3 and start timer
        apb_write(8'h00, 32'd3);
        apb_write(8'h04, 32'd1);
        #50;
        apb_read(8'h08); // Expect 1

        #50 $finish;
    end

endmodule
