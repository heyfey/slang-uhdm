module top(input logic a, input logic [3:0] v, output logic b);
  parameter A = 3;
  parameter P = A;
  foo u1(.x(P));
endmodule
