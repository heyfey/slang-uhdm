module m(input [7:0] a, output [7:0] o);
  assign o = a;
endmodule

module mid #(parameter P = 2) (input [7:0] x, output [7:0] y);
  m u(.a(x & (P + 1)), .o(y));
endmodule

module top(input [7:0] x, output [7:0] y);
  mid #(.P(3)) r(.x(x), .y(y));
endmodule
