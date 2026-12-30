module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  real r = 1.0;
  foo u1(.x(r), .y(b));
endmodule
