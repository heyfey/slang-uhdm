module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 1) (input [2:0] b, input b2, output [3:0] o);
  m u({b, 1'b0}, o);
endmodule
module top(input [2:0] b, input b2, output [3:0] o);
  mid #(2) r(b, b2, o);
endmodule
