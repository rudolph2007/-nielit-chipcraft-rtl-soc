module apb_uart_bridge(
  input wire clk,
  input wire rstn,
  input wire [31:0]PWDATA,
  input wire PWRITE,
  input wire PSEL,
  input wire [31:0]PADDR,
  input wire PENABLE,
  output reg [31:0]PRDATA,
  output reg PREADY,
);
endmodule
