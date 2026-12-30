module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo u1(.x(v[1]), .y(v[2:1]));
endmodule
