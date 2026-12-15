module counter_baseline(
  input clk,
  input rst,
  output reg [3:0] count_base
);
  always@(posedge clk or posedge rst) begin
    if(rst) begin
      count_base<=0;
    end
    else begin
      count_base<=count_base+1;
    end
  end
endmodule
