module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo #(.R(1.5)) u1(.x(a), .y(b));
endmodule
