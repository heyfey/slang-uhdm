module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  assign b = a;
  foo ub(.x(a));
endmodule
