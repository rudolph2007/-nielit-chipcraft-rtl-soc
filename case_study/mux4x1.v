module mux4x1(
    input [1:0]sel,
    output reg [1:0]y
);
always@(*) begin
    case(sel)
    0:y=2'd0;
    1:y=2'd1;
    2:y=2'd2;
    3:y=2'd3;
    default : y=2'd0;
    endcase
end
endmodule
