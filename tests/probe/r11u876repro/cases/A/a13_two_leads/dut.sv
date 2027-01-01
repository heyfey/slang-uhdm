`define DP(a, b) parameter integer ``a``_w = 1, ``b``_w = 2
module m #(
    `DP(x, y)
) (input [x_w-1:0] i, input [y_w-1:0] j);
endmodule
