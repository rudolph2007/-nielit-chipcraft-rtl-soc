module nogate(
  input clk,
  input rst,
  input d,
  output reg q
);
  always@(posedge clk) begin
    if(rst) begin
      q<=0;
    end
    else q<=d;
  end
endmodule
