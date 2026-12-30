module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  wire o1;
  foo u1(o1, a), u2(.x(c));
endmodule
