module mini_soc(
  input clk,
  input rst,
  input sel_alu,
  input sel_mux,
  output [1:0]soc_out
);
  wire [3:0]count;
  wire [1:0]alu_out;
  counter dut(clk,rst,count);
  alu uut(count[3:2],count[1:0],sel_alu,alu_out);
  mux2x1 tut(count[3:2],alu_out,sel_mux,soc_out);
endmodule
