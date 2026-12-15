module dff(
    input clk,
    input rst,
    input d0,d1,d2,d3,
    output reg q0,q1,q2,q3
);
always@(posedge clk ) begin
    if(rst) begin
        q0<=0;
        q1<=0;
        q2<=0;
        q3<=0;
    end
    else begin
        q0 <= q0 | d0;
        q1 <= q1 | d1;
        q2 <= q2 | d2;
        q3 <= q3 | d3;
    end
end

endmodule
