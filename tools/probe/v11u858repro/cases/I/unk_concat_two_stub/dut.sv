module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo u1(.y({n1, a}));
  foo u2(.y(n1));
endmodule
