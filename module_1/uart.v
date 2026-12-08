module uart_receiver #(parameter integer CLK_PER_BIT = 217)(
    input clk,
    input rst_n,
    input serial_in,
    output reg [7:0] data_out,
    output reg data_ready
);
    localparam IDLE  = 2'd0;
    localparam START = 2'd1;
    localparam RECV  = 2'd2;
    localparam STOP  = 2'd3;

    reg [1:0] state;
    reg [7:0] clk_count;
    reg [7:0] data_buf;
    reg [2:0] bit_index;
    reg rx_meta;
    reg rx_sync;

    always @(posedge clk) begin
        rx_meta <= serial_in;
        rx_sync <= rx_meta;
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            state      <= IDLE;
            clk_count  <= 8'd0;
            bit_index  <= 3'd0;
            data_buf   <= 8'd0;
            data_out   <= 8'd0;
            data_ready <= 1'b0;
        end
        else begin
            data_ready <= 1'b0;
            case (state)
                IDLE: begin
                    clk_count <= 8'd0;
                    bit_index <= 3'd0;
                    if (rx_sync == 1'b0) begin
                        state <= START;
                    end
                end

                START: begin
                    if (clk_count == (CLK_PER_BIT >> 1)) begin
                        clk_count <= 8'd0;
                        if (rx_sync == 1'b0) begin
                            state <= RECV;
                        end
                        else begin
                            state <= IDLE;
                        end
                    end
                    else begin
                        clk_count <= clk_count + 1'b1;
                    end
                end

                RECV: begin
                    if (clk_count == CLK_PER_BIT - 1) begin
                        clk_count           <= 8'd0;
                        data_buf[bit_index] <= rx_sync;
                        if (bit_index == 3'd7) begin
                            bit_index <= 3'd0;
                            state     <= STOP;
                        end
                        else begin
                            bit_index <= bit_index + 1'b1; // Increment bit_index
                        end
                    end
                    else begin
                        clk_count <= clk_count + 1'b1;     // Increment clk_count
                    end
                end

                STOP: begin
                    if (clk_count == CLK_PER_BIT - 1) begin
                        clk_count  <= 8'd0;
                        data_ready <= 1'b1;
                        data_out   <= data_buf;
                        state      <= IDLE;
                    end
                    else begin
                        clk_count <= clk_count + 1'b1;
                    end
                end

                default: state <= IDLE;
            endcase
        end
    end
endmodule

