module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module mid #(parameter int unsigned P = 2) (input [7:0] e, output [3:0] o);
  m u(e[P:0], o);
endmodule
module top(input [7:0] e, output [3:0] o);
  mid #(.P(3)) r(e, o);
endmodule
