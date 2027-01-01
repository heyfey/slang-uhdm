`define WP(name) ``name``_w
`define DN(n) wire [3:0] `WP(``n``) = 4'd1;
module m (input [3:0] i);
    `DN(x)
endmodule
