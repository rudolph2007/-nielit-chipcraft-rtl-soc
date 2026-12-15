`timescale 1ns/1ns
module pos_latch_gating_tb;
  reg clk=0;
  reg rst=1;
  reg en=0;
  wire [3:0]count;
  wire gated_clk;
  always #5 clk=~clk;
  pos_latch_gating dut (clk,rst,en,count,gated_clk);
  initial begin
    $dumpfile("pos_latch_gating.vcd");
    $dumpvars(0,pos_latch_gating_tb);
    #12 rst=0;
    #10 en=1; #30 en=0;
    #5 en=1; #3 en=0;
    #40 en=1;#20 en=0;
    #30 $finish;
    
  end
endmodule
