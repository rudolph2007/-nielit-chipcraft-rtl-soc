module gate(
  input clk,
  input rst,
  input d,
  input enable,
  output reg q
);
  wire gate_clk;
  assign gate_clk=enable&clk;
  always@(posedge gate_clk) begin
    if(rst) begin
      q<=0;
    end
    else q<=d;
  end
endmodule
