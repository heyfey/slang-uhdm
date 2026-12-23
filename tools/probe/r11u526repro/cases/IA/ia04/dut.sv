// module instance array, ordered list with a written select (stays a select)
module sub(input [1:0] a, output y); assign y = ^a; endmodule
module top(input [9:0] a, output [3:0] y);
  sub s [3:0] (a[7:0], y);
endmodule
