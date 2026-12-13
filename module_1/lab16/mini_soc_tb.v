`timescale 1ns/1ns
module mini_soc_tb;
  reg clk;
  reg rst;
  reg sel_alu;
  reg sel_mux;
  wire [1:0]soc_out;
  always #5 clk=~clk;
 
  wire [3:0]count;
  wire [1:0]alu_out;
  counter dut(clk,rst,count);
  alu uut(count[3:2],count[1:0],sel_alu,alu_out);
  mux2x1 tut(count[3:2],alu_out,sel_mux,soc_out);
  initial begin
    $dumpfile("mini_soc.vcd");
    $dumpvars(0,mini_soc_tb);
    
  end
endmodule
