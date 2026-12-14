`timescale 1ns/1ns
module mini_soc_tb;
  reg clk=0;
  reg rst=0;
  reg sel_alu=0;
  reg sel_mux=0;
  wire [1:0]soc_out;
  always #5 clk=~clk;
 
  wire [3:0]count;
  wire [1:0]alu_out;
  mini_soc dut(clk,rst,sel_alu,sel_mux,soc_out);
  initial begin
    $dumpfile("mini_soc.vcd");
    $dumpvars(0,mini_soc_tb);
    #10 rst=0;
    #20 sel_alu=1; #30 sel_mux=1;
    #40 sel_alu=0; #20 sel_mux=0;
    #50 $finish;
    
  end
endmodule
