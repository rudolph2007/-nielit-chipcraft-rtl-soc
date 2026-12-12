`timescale 1ns/1ns
module cdc_sync_tb;
  reg async_in=0;
  reg clk=0;
  wire synced;
  always #5 clk=~clk;
  cdc_sync dut(async_in,clk,synced);
  initial begin
    $dumpfile("cdc_sync.vcd");
    $dumpvars(0,cdc_syn_tb);
    #5 async_in=0;
    #7 async_in=1;
    #9 async_in=0;
    #6 async_in=1;
    #50 $finish;
  end

endmodule
