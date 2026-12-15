module counter_pwr_gate(
  input clk,
  input rst,
  input power_on,
  output reg [3:0] count_pwr_gate
);
  always@(posedge clk or posedge rst) begin
    if(rst) begin
      count_pwr_gate<=0;
    end
    else if(power_on) begin
      count_pwr_gate<=count_pwr_gate+1;
    end
  end
endmodule
