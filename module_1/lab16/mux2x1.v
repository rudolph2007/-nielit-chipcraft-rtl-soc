module mux2x1(
  input [1:0]in0,
  input [1:0]in1, 
  input sel,
  output reg [1:0]mux_out
);
  always@(*) begin
    mux_out<=(sel)?in1:in0;
  end
endmodule
