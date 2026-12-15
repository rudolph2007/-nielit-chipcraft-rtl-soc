module pos_latch_gating(
  input clk,
  input rst,
  input en,
  output reg [3:0] count,
  output gated_clk
);
  reg en_latch;
  assign gated_clk =clk&en_latch;
  always@( clk or en) begin
    if(clk) begin
      en_latch<=en;
    end
  end
  
  always@(posedge gated_clk or posedge rst) begin
    if(rst) begin
      count<=0;
    end
    else count<=count+1;
  end
    
endmodule
