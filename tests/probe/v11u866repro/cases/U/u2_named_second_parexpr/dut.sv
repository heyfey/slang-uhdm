module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  parameter P = 2;
  foo u1(.y(b), .x(P + 1));
endmodule
