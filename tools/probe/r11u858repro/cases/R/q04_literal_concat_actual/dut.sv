module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo u1(.x({1'b1, 1'b0}), .y(b));
endmodule
