// ordered list with written selects and an expression actual (the written shape stays)
module sub(input [1:0] a, input b, output y); assign y = ^a ^ b; endmodule
module top(input [9:0] a, input [3:0] b, output [3:0] y);
  sub s [3:0] (a[7:0], ~b, y[3:0]);
endmodule
