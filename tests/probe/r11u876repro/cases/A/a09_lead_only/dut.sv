`define DP(port) parameter integer ``port = 1
module m #(
    `DP(x)
) (input [x-1:0] i);
endmodule
