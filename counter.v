

module counter (
    input clk,       // Clock input
    input rst,       // Active-high reset
    output reg [3:0] count // 4-bit counter output
    );

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 4'b0000; // Reset to 0
        end
        else begin
            count <= count + 1; // Increment on each clock
        end
    end
endmodule

