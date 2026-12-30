// a bit-select with a parameter index: the index is its value
module top(input logic [3:0] v);
  parameter P = 2;
  foo u1(.x(v[P]));
endmodule
