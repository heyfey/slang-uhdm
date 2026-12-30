// abstains: a part-select bound that is a parameter (golden: the
// param_assign's clone; Verilator t_param_first_a `varwidth[X:0]`)
module top(input logic [3:0] v);
  parameter P = 2;
  foo u1(.x(v[P:0]));
endmodule
