`timescale 1ns/1ps

module spi_master_tb;

    logic clk, rst_n, start, miso, mosi, sclk, ss, done;
    logic [7:0] tx_data, rx_data;

    // Instantiate DUT
    spi_master #(8) dut (
        .clk(clk), .rst_n(rst_n), .start(start),
        .tx_data(tx_data), .rx_data(rx_data),
        .miso(miso), .mosi(mosi), .sclk(sclk),
        .ss(ss), .done(done)
    );

    // Clock gen
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Driving MISO (The bit stream from "Slave")
    initial begin
        miso = 0; 
        // We wait for SS to go low, then provide data
        forever begin
            @(negedge sclk);
            if (!ss) miso = $random; // Provide random bits as MISO
        end
    end

    // Main Stimulus
    initial begin
        rst_n = 0; start = 0; tx_data = 8'hA5;
        #20 rst_n = 1;
        #20 start = 1;
        #10 start = 0;
        
        wait(done);
        #50;
        $display("Test Complete. Received: %h", rx_data);
        $finish;
    end
endmodule