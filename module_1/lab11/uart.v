module uart(
  input wire clk,
  input wire rstn,
  input wire [7:0]tx_data,
  input wire tx_write,
  output reg [7:0]rx_data,
  output reg rx_ready,
  output reg tx_busy
);
  reg [7:0]tx_reg;
  always@(posedge clk or negedge rstn) begin
    if(!rstn) begin
      rx_data<=8'h0;
      tx_busy<=0;
      rx_ready<=0;
      tx_reg<=8'h0;
    end
    else begin
      rx_ready=0;
      if(tx_write) begin
        tx_rag<=tx_data;
        tx_busy<=1;
        rx_data<=tx_data;
        rx_ready<=1;
        tx_busy<=0;
      end
    end
  end
endmodule
