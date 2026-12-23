// module instance array with a parameter override (not UDP shape), ordered list
module sub #(parameter W = 2) (input [W-1:0] a, output y); assign y = ^a; endmodule
module top(input [7:0] a, output [3:0] y);
  sub #(2) s [3:0] (a, y);
endmodule
