// abstains: an `int` variable with an initializer (golden: the
// declaration's own initializer object at the port)
module top(input logic a);
  int k1 = 3;
  foo u1(.x(k1));
endmodule
