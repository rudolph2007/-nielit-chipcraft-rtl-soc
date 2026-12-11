module top_level(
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
  apb_uart_bridge dut(
    .clk(clk),
    .rstn(rstn),
    .PWDATA(PWDATA),
    .PWRITE(PWRITE),
    .PSEL(PSEL),
    .PADDR(PADDR),
    .PENABLE(PENABLE),
    .PREADY(PREADY),
    .PRDATA(PRDATA)
  );
  
endmodule
