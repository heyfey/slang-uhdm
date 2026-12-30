module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  logic w = 1'b1;
  foo u1(.x(w), .y(b));
endmodule
