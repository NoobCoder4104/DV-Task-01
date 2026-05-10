`timescale 1ns/1ps

module spi_master #(
    parameter DATA_WIDTH = 8
)(
    input  logic                   clk,
    input  logic                   rst_n,
    input  logic                   start,
    input  logic [DATA_WIDTH-1:0]  tx_data,
    output logic [DATA_WIDTH-1:0]  rx_data,
    input  logic                   miso,     // Changed name to 'miso' (Input)
    output logic                   mosi,     // Output
    output logic                   sclk,     // Output
    output logic                   ss,       // Output
    output logic                   done      // Output
);

    typedef enum logic [1:0] {IDLE, LOAD, TRANSFER, DONE} state_t;
    state_t state;
    logic [2:0] bit_cnt;
    logic [DATA_WIDTH-1:0] shift_reg;

    assign sclk = (state == TRANSFER) ? clk : 1'b0;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            {mosi, ss, done, bit_cnt, shift_reg, rx_data} <= '0;
            ss <= 1'b1;
        end else begin
            case (state)
                IDLE: begin
                    done <= 1'b0;
                    ss   <= 1'b1;
                    if (start) begin
                        shift_reg <= tx_data;
                        state     <= LOAD;
                    end
                end
                LOAD: begin
                    ss      <= 1'b0;
                    bit_cnt <= 3'b111;
                    state   <= TRANSFER;
                end
                TRANSFER: begin
                    mosi <= shift_reg[bit_cnt];
                    rx_data[bit_cnt] <= miso; // Sampling the input
                    if (bit_cnt == 0) state <= DONE;
                    else bit_cnt <= bit_cnt - 1;
                end
                DONE: begin
                    ss    <= 1'b1;
                    done  <= 1'b1;
                    state <= IDLE;
                end
            endcase
        end
    end
endmodule