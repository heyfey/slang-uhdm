module m(input [1:0] i, output [1:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 1) (output [1:0] o);
  m u({1'b1 << P, 1'b0}, o);
endmodule
module top(output [1:0] o);
  mid #(.P(2)) r(o);
endmodule
