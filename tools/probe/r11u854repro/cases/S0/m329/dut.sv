`define WP(name) ``name``_w
`define DP(port) parameter integer `WP(``port``) = 1

module top #(
    `DP(x)
) ();
endmodule
