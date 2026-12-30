module top(input logic a, output logic b);
  parameter P = 4'hA;
  foo u1(.x(P));
endmodule
