// a parameter as the whole actual of an unknown module's instance: the
// window reads its value (golden: the param_assign's constant)
module top(input logic a);
  parameter P = 2;
  foo u1(.x(P));
endmodule
