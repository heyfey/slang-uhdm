`define DP(port) parameter string s = "a ``b", parameter integer port``_width = 1
module m #(
    `DP(x)
) (input [x_width-1:0] i);
endmodule
