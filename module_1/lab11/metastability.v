module metastability(
  input async_in,
  input clk,
  output reg sampled
);
  always@(posedge clk) begin
    sampled<=async_in;
  end
endmodule
