// Simple 8-bit Up Counter with Reset
// File: counter.sv

module counter #(
    parameter WIDTH = 8
)(
    input  logic             clk,      // Clock input
    input  logic             rst_n,    // Active-low reset
    input  logic             enable,   // Counter enable
    output logic [WIDTH-1:0] count     // Counter output
);

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= '0;
        end else if (enable) begin
            count <= count + 1'b1;
        end
    end

endmodule
