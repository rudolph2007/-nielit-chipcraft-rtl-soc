`timescale 1ns/1ns
module simple_timer_tb;
  reg rst=0;
  reg clk=0;
  reg start=0;
  reg load_val[WIDTH-1:0];
  wire done;
  always #5 clk=~clk;
  simple_timer dut(clk,rst,start,load_val,done);
  initial begin
    $dumpfile("simple_timer.vcd");
    $dumpvars(0,simple_timer_tb);
    #10; rst=0;
    #5; load_val=8'd5;start=1;
    #20;start=0;
    #100; #5; load_val=8'd3;start=1;
    #20;start=0;
    #50 $finish;
  end
endmodule
