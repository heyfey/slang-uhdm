module top; logic [7:0] x, y [3:0]; logic r; m u(.rst(r), .a(x), .b(y)); endmodule
module m(input logic rst, logic [7:0] a, b [3:0]);
endmodule
