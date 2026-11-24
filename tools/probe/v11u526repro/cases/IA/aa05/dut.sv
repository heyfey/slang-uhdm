// ordered list with a concatenation and an empty connection
module sub(input [1:0] a, input b, output y); assign y = ^a | b; endmodule
module top(input [3:0] a, input [3:0] c, output [1:0] y);
  sub s [1:0] ({a[1:0], c[1:0]}, , y);
endmodule
