module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  wire w2 = a;
  foo u1(.x(w2), .y(b));
endmodule
