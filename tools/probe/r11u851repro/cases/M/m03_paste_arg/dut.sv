`define WIDTH_PARAM(name) ``name``_width
`define DECL_PARAM(port) parameter integer `WIDTH_PARAM(``port``) = 1
module top #(
    `DECL_PARAM(x)
) (input [(x_width-1):0] x, output [(x_width-1):0] o);
  assign o = x;
endmodule
