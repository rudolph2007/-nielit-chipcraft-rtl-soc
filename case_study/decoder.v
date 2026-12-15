module decoder(
    input [1:0]A,
    input en,
    output  y0,y1,y2,y3
);
reg [3:0]out;
always@(*) begin
    if(!en) begin
        out=0;
    end
    else begin
        case(A)
        2'd0:out=4'b0001;
        2'd1:out=4'b0010;
        2'd2:out=4'b0100;
        2'd3:out=4'b1000;
        default : out=0;
        endcase
    end
end
assign y0=out[0];
assign y1=out[1];
assign y2=out[2];
assign y3=out[3];
endmodule
