module alu(
  input clk,
  input rst,
  input [1:0]a,
  input [1:0]b,
  input sel,
  output reg [1:0]alu_out
);
  always@(posedge clk)begin
    if(rst) begin
      alu_out<=0;
    end
    else begin
      alu_out<=(sel)?a-b:a+b;
    end
  end
endmodule
