module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  zed u2(.x(c), .y(b));
  foo u1(.x(a), .y(b));
endmodule
