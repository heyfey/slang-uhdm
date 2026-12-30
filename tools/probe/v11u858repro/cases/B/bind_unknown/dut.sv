module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  assign b = a;
endmodule
bind top foo ub(.x(a));
