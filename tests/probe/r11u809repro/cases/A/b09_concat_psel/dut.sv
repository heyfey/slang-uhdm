module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [7:0] e, input b, output [3:0] o);
  m u({b, e[P:0]}, o);
endmodule
module top(input [7:0] e, input b, output [3:0] o);
  mid #(.P(2)) r(e, b, o);
endmodule
