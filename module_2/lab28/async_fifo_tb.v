`timescale 1ns/1ns
module async_fifo_tb;
  reg wr_clk=0;
  reg rd_clk=0;
  reg rst_n=0;
  reg wr_en=0;
  reg rd_en=0;
  reg [7:0]wr_data;
  wire [7:0]rd_data;
  wire full;
  wire empty;
  always #5 wr_clk=~wr_clk;
  always #7 rd_clk=~rd_clk;
  async_fifo dut(wr_clk,rd_clk,rst_n,wr_en,rd_en,wr_data,rd_data,full,empty);
  initial begin
    $dumpfile("async_fifo.vcd");
    $dumpvars(0,async_fifo_tb);
    #5 rst_n=1;
    repeat (8) begin
      @(posedge wr_clk );
      if(!full) begin
        wr_en<=1;
        wr_data<=wr_data+1;
      end
    end
    wr_en<=0;
    repeat (8) begin
      @(posedge rd_clk );
      if(!empty) begin
        rd_en<=1;
      end
      @(posedge rd_clk);
      rd_en<=0;
    end
    #50 $finish;
  end
endmodule
