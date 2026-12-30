module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo u1[0:3](.x(v), .y(b));
endmodule
