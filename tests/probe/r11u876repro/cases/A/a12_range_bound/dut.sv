`define WP(name) ``name``_width
module m #(
    parameter integer x_width = 4
) (input [`WP(x)-1:0] i);
endmodule
