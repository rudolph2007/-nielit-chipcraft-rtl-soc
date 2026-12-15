module counter_clk_gate(
  input clk,
  input rst,
  input enable,
  output reg [3:0] count_clk_gate
);
  always@(posedge clk or posedge rst) begin
    if(rst) begin
      count_clk_gate<=0;
    end
    else if(enable) begin
      count_clk_gate<=count_clk_gate+1;
    end
  end
endmodule
