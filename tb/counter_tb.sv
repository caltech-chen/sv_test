// Testbench for 8-bit Counter
// File: counter_tb.sv

`timescale 1ns/1ps

module counter_tb;

    // Parameters
    parameter WIDTH = 8;
    parameter CLK_PERIOD = 10;  // 10ns clock period (100MHz)

    // Testbench signals
    logic             clk;
    logic             rst_n;
    logic             enable;
    logic [WIDTH-1:0] count;

    // Instantiate the counter module
    counter #(
        .WIDTH(WIDTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .enable(enable),
        .count(count)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end

    // Test stimulus
    initial begin
        // Initialize signals
        rst_n = 0;
        enable = 0;

        // Apply reset
        #(CLK_PERIOD*2);
        rst_n = 1;

        // Enable counter
        #(CLK_PERIOD);
        enable = 1;

        // Run for several clock cycles
        #(CLK_PERIOD*20);

        // Disable counter
        enable = 0;
        #(CLK_PERIOD*5);

        // Re-enable counter
        enable = 1;
        #(CLK_PERIOD*20);

        // Test reset while counting
        rst_n = 0;
        #(CLK_PERIOD*2);
        rst_n = 1;

        // Continue counting
        #(CLK_PERIOD*30);

        // End simulation
        $display("Simulation completed successfully!");
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time=%0t rst_n=%b enable=%b count=%h",
                 $time, rst_n, enable, count);
    end

    // Optional: Generate VCD file for waveform viewing
    initial begin
        $dumpfile("counter_tb.vcd");
        $dumpvars(0, counter_tb);
    end

endmodule
