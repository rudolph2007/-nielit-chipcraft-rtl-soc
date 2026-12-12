module cdc_sync(
  input async_in,
  input clk,
  output reg synced
);
  reg stage1;
  always@(posedge clk) begin
    stage1<=async_in;
    synced<=stage1;
  end
endmodule
