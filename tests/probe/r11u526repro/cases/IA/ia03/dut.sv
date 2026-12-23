// two-dimensional module instance array, ordered list
module inv(input a, output y); assign y = ~a; endmodule
module top(input [5:0] a, output [5:0] y);
  inv m [1:0][2:0] (a, y);
endmodule
