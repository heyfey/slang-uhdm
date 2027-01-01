`define DP(port) parameter integer ``port``_width = 1
module m #(
    `DP(x)
) (input [x_width-1:0] i);
endmodule
