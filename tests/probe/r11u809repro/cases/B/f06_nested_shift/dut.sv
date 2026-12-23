module m(input [7:0] i, output [7:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [7:0] e, output [7:0] o);
  m u((2'd1 << P) << 1, o);
endmodule
module top(input [7:0] e, output [7:0] o);
  mid #(.P(3)) r(e, o);
endmodule
