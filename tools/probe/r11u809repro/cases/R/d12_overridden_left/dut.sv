module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module mid #(parameter Q = 2'd1, parameter P = 2) (input [7:0] e, output [3:0] o);
  m u(Q << P, o);
endmodule
module top(input [7:0] e, output [3:0] o);
  mid #(.Q(3'd1), .P(1)) r(e, o);
endmodule
