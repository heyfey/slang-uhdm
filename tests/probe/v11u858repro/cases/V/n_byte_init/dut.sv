module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  byte k = 3;
  foo u1(.x(k));
endmodule
