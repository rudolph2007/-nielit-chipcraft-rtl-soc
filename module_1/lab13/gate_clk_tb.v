`timescale 1ns/1ns
module gate_clk_tb;
  reg clk;
  reg rst;
  reg enable;
  reg d;
  wire reg q;
  nogate dut(.clk(clk),.rst(rst),.d(d),.q(q));
  gate dut(.clk(clk),.rst(rst),.d(d),.q(q),.enable(enable));
  always #5 clk=~clk;
  initial begin
    $dumpfile("gate_clk.vcd");
    $dumpvars(0,gate_clk_tb);
    rst=1;d=0;enable=0;
    #10 rst=0;d=1;
    #20 ; enable=1;
    #30 enable=0; d=0;
    #30 $finish;
  end
endmodule
