module apb_uart_bridge(
  input wire clk,
  input wire rstn,
  input wire [31:0]PWDATA,
  input wire PWRITE,
  input wire PSEL,
  input wire [31:0]PADDR,
  input wire PENABLE,
  output reg [31:0]PRDATA,
  output reg PREADY
);
  reg [7:0]tx_data;
  reg tx_write;
  reg [7:0]rx_data;
  reg tx_busy;
  reg rx_ready;
  uart dut(
    .clk(clk),
    .rstn(rstn),
    .tx_data(tx_data),
    .rx_data(rx_data),
    .tx_busy(tx_busy),
    .rx_ready(rx_ready),
    .tx_write(tx_write)
  );
  always@(posedge clk or negedge rstn) begin
    if(!rstn) begin
      PREADY<=0;
      PRDATA<=32'h0;
      tx_data<=8'h0;
      tx_write<=8'h0;
    end
    else begin
      PREADY<=0;
      tx_write<=0;
      if(PENABLE && PSEL) begin
        PREADY<=1;
        if(PWRITE) begin
          case(PADDR [7:0])
            8'h00: begin tx_data<=PWDATA;
                   tx_write<=1; 
                   end
            default : begin  tx_data<=8'h0;
                      tx_write<=0; 
                      end
          endcase
        end else begin
          case(PADDR[7:0])
            8'h04: PRDATA<={24'h0,rx_data};
            8'h08: PRDATA<={30'h0,tx_busy,rx_ready};
            default: PRDATA<=32'h0;
          endcase
        end
      end
    end
  end
endmodule
