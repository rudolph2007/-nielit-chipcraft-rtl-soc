module alu(
  input [1:0]a,
  input [1:0]b,
  input sel,
  output reg [1:0]alu_out
);
  always@(*) begin
    alu_out<=(sel)?a-b:a+b;
  end
endmodule
