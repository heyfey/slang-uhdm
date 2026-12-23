module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [2:0] b, output [3:0] o);
  m u(b | (1'b1 << P), o);
endmodule
module top(input [2:0] b, output [3:0] o);
  mid #(.P(1)) r(b, o);
endmodule
