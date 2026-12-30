module top #(parameter P = 1) (input logic a, input logic c, input logic [3:0] v, output logic b);
  foo u1(.x(v[P]), .y(b));
endmodule
