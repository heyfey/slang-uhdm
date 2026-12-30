// a part-select whose bound is an operation over literals (UtdSV
// `x[145-1:0]`)
module top(input logic [3:0] v);
  foo u1(.x(v[4-1:0]));
endmodule
