// a concatenation of a literal and a select with a literal-operation bound
// (UtdSV `{5'b00000, x[...]}`)
module top(input logic [3:0] v);
  foo u1(.x({2'b00, v[4-1:2]}));
endmodule
