module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo u1(.x(a), .y({n1, n2}));
  assign b = n1;
endmodule
