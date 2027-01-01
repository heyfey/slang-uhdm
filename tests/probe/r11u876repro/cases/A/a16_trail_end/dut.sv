`define WP(name) name``
module m #(
    parameter integer x = 4
) (input [`WP(x)-1:0] i);
endmodule
