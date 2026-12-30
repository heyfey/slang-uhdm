// the pair of w10: a concatenation of nets stays an operation
module top(input logic a, input logic c);
  foo u1(.x({a, c}));
endmodule
