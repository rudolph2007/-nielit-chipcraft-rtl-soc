`timescale 1ns/1ns
module metastability_tb;
  reg async_in=0;
  reg clk=0;
  wire sampled;
  always #5 clk=~clk;
  metastability dut(async_in,clk,sampled);
  initial begin
    $dumpfile("metastability.vcd");
    $dumpvars(0,metastability_tb);
    #5 async_in=0;
    #7 async_in=1;
    #9 async_in=0;
    #6 async_in=1;
    #50 $finish;
  end
  
endmodule
