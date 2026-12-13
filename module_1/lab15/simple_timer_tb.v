`timescale 1ns/1ns
module simple_timer_tb;
  reg rst=0;
  reg clk=0;
  reg start=0;
  reg load_val[WIDTH-1:0];
  wire done;
  always #5 clk=~clk;
  simple_timer dut(rst,clk,start,load_val,done);
endmodule
