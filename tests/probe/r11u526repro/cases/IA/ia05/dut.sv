// module instance array, NAMED connections (the existing arm), for contrast
module sub(input [1:0] a, output y); assign y = ^a; endmodule
module top(input [7:0] a, output [3:0] y);
  sub s [3:0] (.a(a), .y(y));
endmodule
