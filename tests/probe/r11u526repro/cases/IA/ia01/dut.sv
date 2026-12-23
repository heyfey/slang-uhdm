// module instance array, ordered list (UDP shape), actual N x port width (sliced)
module sub(input [1:0] a, output y); assign y = ^a; endmodule
module top(input [7:0] a, output [3:0] y);
  sub s [3:0] (a, y);
endmodule
