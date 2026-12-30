module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo u1(n1, a);
  assign b = n1;
endmodule
