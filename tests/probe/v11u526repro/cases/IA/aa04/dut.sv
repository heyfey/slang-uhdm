// ordered list, ascending instance range, actual a parent port of the same width per element
module sub(input [3:0] a, output [3:0] y); assign y = a + 4'd1; endmodule
module top(input [3:0] a, output [15:0] y);
  sub s [0:3] (a, y);
endmodule
