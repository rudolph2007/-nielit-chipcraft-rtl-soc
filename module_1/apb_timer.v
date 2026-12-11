`timescale 1ns/1ns
module apb_timer #(parameter WIDTH = 8) (
    input  wire        PCLK,
    input  wire        PRESETn,
    input  wire        PSEL,
    input  wire        PENABLE,
    input  wire        PWRITE,
    input  wire [7:0]  PADDR,
    input  wire [31:0] PWDATA,
    output reg  [31:0] PRDATA,
    output reg         timer_done
);

    reg [WIDTH-1:0] load_val;
    reg [WIDTH-1:0] count;
    reg             running;

    // Combined sequential logic (single driver for all registers)
    always @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            load_val   <= {WIDTH{1'b0}};
            count      <= {WIDTH{1'b0}};
            running    <= 1'b0;
            timer_done <= 1'b0;
        end else begin
            // Default: keep timer_done as a 1-cycle pulse (or remove this line to hold until cleared)
            // timer_done <= 1'b0; 

            // 1. Timer countdown logic
            if (running) begin
                if (count == 0) begin
                    timer_done <= 1'b1;
                    running    <= 1'b0;
                end else begin
                    count      <= count - 1'b1;
                    timer_done <= 1'b0;
                end
            end

            // 2. APB Write access phase (takes priority if writing on same cycle)
            if (PSEL && PENABLE && PWRITE) begin
                case (PADDR)
                    8'h00: load_val <= PWDATA[WIDTH-1:0];
                    8'h04: begin
                        running <= PWDATA[0];
                        if (PWDATA[0]) begin
                            count      <= load_val; // Pre-load counter on start
                            timer_done <= 1'b0;     // Clear previous done flag
                        end
                    end
                    8'h08: if (PWDATA[0]) timer_done <= 1'b0; // Optional: Write-1-to-clear
                    default: ; // Do not overwrite load_val on other addresses
                endcase
            end
        end
    end

    // APB Read logic
    always @(*) begin
        PRDATA = 32'h0;
        if (PSEL && !PWRITE) begin
            case (PADDR)
                8'h00:   PRDATA = {{(32-WIDTH){1'b0}}, load_val};
                8'h04:   PRDATA = {31'b0, running};
                8'h08:   PRDATA = {31'b0, timer_done};
                default: PRDATA = 32'h0;
            endcase
        end
    end

endmodule
