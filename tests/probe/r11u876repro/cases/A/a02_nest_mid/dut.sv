`define WP(name) w_``name``_width
`define DP(port) parameter integer `WP(``port``) = 1
module m #(
    `DP(x)
) (input [w_x_width-1:0] i);
endmodule
