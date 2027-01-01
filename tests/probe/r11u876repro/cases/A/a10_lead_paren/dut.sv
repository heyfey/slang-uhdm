`define DP(port) parameter integer x_width = (``port``_w + 1)
module m #(
    parameter integer x_w = 2,
    `DP(x)
) (input [x_width-1:0] i);
endmodule
