// an ordered list of a 1-bit port fed a scalar net (broadcast) and an interface-free wire
module sub(input a, input b, output y); assign y = a ^ b; endmodule
module top(input clk, input [3:0] d, output [3:0] q);
  wire w = clk;
  sub s [3:0] (w, d, q);
endmodule
