// abstains: a real variable with an initializer (Unisim RFADC)
module top(input logic a);
  real r1 = 1.0;
  foo u1(.x(r1));
endmodule
