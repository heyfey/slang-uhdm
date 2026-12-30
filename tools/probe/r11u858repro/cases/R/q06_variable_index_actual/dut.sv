module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  logic [1:0] i;
  foo u1(.x(v[i]), .y(b));
endmodule
