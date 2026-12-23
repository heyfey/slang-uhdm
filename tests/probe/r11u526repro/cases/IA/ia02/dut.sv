// module instance array, ordered list, actual = port width (replicated)
module sub(input [1:0] a, input b, output y); assign y = ^a ^ b; endmodule
module top(input [1:0] a, input [3:0] b, output [3:0] y);
  sub s [3:0] (a, b, y);
endmodule
