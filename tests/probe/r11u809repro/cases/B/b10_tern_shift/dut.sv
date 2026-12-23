module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [7:0] e, input p, output [3:0] o);
  m u(p ? 1'b1 << P : 1'b0, o);
endmodule
module top(input [7:0] e, input p, output [3:0] o);
  mid #(.P(3)) r(e, p, o);
endmodule
