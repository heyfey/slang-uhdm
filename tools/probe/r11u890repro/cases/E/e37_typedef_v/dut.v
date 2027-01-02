module top(input [1:0] a, output [1:0] b);
  typedef logic [1:0] t;
  t x;
  assign x = a;
  assign b = x;
endmodule
