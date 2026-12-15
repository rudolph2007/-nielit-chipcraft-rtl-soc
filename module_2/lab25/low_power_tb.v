`timescale 1ns/1ns
module low_power_tb;
  reg clk=0;
  reg rst=1;
  reg enable=0;
  reg power_on=0;
  wire [3:0] count_base,count_clk_gate,count_pwr_gate;
  always #5 clk=~clk;
  counter_base
endmodule
