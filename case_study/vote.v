module vote(
    input clk,
    input rst,
    input v0,v1,v2,v3,
    output reg [2:0]count,
    output reg max_vote
);
wire [2:0] sum = v0 + v1 + v2 + v3;
always @(posedge clk) begin
    if (rst) begin
        count <= 3'd0;
        max_vote <= 1'b0;
    end else begin
        count <= sum;
        max_vote <= (sum == 3'd4);
    end
end

endmodule
