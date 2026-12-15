module top_module(
    input clk,
    input rst,
    input en_global,
    input [1:0]sel,
    output [2:0]count,
    output  max_vote
);
wire [1:0]A;
wire y0,y1,y2,y3;
wire v0,v1,v2,v3;
mux4x1 u_mux(sel,A);
decoder u_decoder(A,en_global,y0,y1,y2,y3);
dff u_dff(clk,rst,y0,y1,y2,y3,v0,v1,v2,v3);
vote u_vote(clk,rst,v0,v1,v2,v3,count,max_vote);
endmodule
