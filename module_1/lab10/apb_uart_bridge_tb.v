`timescale 10ns/10ns
module apb_uart_bridge_tb;
  reg clk=0;
  reg rstn;
  reg [31:0] PWDATA;
  reg [31:0] PADDR;
  reg  PWRITE;
  reg PENABLE;
  reg [31:0] PRDATA;
  reg PREADY;
  apb_uart_bridge dut (
    .clk(clk),
    .rstn(rstn),
    .PWDATA(PWDATA),
    .PWRITE(PWRITE),
    .PSEL(PSEL),
    .PADDR(PADDR),
    .PENABLE(PENABLE),
    .PREADY(PREADY),
    .PRDATA(PRDATA),
    
  );
endmodule
