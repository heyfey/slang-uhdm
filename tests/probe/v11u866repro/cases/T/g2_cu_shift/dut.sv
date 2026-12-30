module top(input logic a, output logic b);
  parameter P = 1 << 5;
  foo u1(.x(P));
endmodule
