`timescale 10ns/10ns
module apb_uart_bridge_tb;
  reg clk=0;
  reg rstn;
  reg [31:0] PWDATA;
  reg [31:0] PADDR;
  reg  PWRITE;
  reg PENABLE;
  wire [31:0] PRDATA;
  wire PREADY;
  reg PSEL;
  top_level dut (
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
  always #5 clk=~clk;
  initial begin
    rstn=0;
    PWDATA=0;
    PWRITE=0;
    PADDR=0;
    PSEL=0;
    PENABLE=0;
    #100;
    rstn=1;
    apb_write(32'h00,32'hA5);
    apb_read(32'h04);
    apb_read(32'h08);

    apb_write(32'h00,32'hC3);
    apb_read(32'h04);
    apb_read(32'h08);
    #100;
    $finish;
    
  end
  task apb_write(input [31:0]addr, input [31:0]data); begin
    @(posedge clk)
    PADDR=addr;
    PWDATA=data;
    PWRITE=1;
    PSEL=1;
    PENABLE=0;
    @(posedge clk)
      PENABLE=1;
    @(posedge clk)
    PSEL=0;
    PENABLE=0;
    $display("APB WRITE : ADDR= %h, DATA=%h",addr,data);
  end
    
  endtask
    task apb_read(input [31:0]addr); 
    begin
    @(posedge clk)
    PADDR=addr;
    PWRITE=0;
    PSEL=1;
    PENABLE=0;
    @(posedge clk)
      PENABLE=1;
    @(posedge clk)
    PSEL=0;
    PENABLE=0;
      $display("APB READ : ADDR= %h, DATA=%h",addr,PRDATA);
    end
    
  endtask
      initial begin
        $dumpfile("apb_uart_bridge.vcd");
        $dumpvars(0,apb_uart_bridge_tb);
      end
endmodule
