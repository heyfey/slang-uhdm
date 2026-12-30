// the pair of w05: an operation over nets stays an operation
module top(input logic a, input logic c);
  foo u1(.x(a & c));
endmodule
