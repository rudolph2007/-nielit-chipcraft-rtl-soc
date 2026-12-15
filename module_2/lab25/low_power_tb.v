`timescale 1ns/1ns
module low_power_tb;
  reg clk=0;
  reg rst=1;
  reg enable=0;
  reg power_on=0;
  wire [3:0] count_base,count_clk_gate,count_pwr_gate;
  always #5 clk=~clk;
  counter_baseline dut (clk,rst,count_base);
  counter_clk_gate uut (clk,rst,enable,count_clk_gate);
  counter_pwr_gate tut (clk,rst,power_on,count_pwr_gate);
  initial begin
  $dumpfile("low_power.vcd");
  $dumpvars(0,low_power_tb);

  #10 rst =0;
  #10 enable =1; power_on=1;
  #30 enable=0;
  #20 power_on=0;
  #20 enable =1;power_on=1;
  #40 $finish;
  end
endmodule
