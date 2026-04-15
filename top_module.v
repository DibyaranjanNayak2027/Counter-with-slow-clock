

module top_module(
    input clk, rst,
    output [3:0] led,
    output slw_clk
);

    clock_divider slow_clk (
        .clk(clk),
        .rst(rst),
        .slw_clk(slw_clk)
    );

    counter my_count(
        .slw_clk(slw_clk),
        .rst(rst),
        .count(led)
    );

endmodule
