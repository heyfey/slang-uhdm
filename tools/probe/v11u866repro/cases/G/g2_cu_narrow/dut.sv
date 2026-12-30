module top(input logic a, output logic b);
  parameter A = 1'b1;
  parameter [3:0] P = A;
  foo u1(.x(P));
endmodule
