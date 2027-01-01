`define WP(name) width_``name
`define DP(port) parameter integer `WP(``port``) = 1
module m #(
    `DP(x)
) (input [width_x-1:0] i);
endmodule
