module top(input logic a, output logic b);
  parameter P = 'sd3;
  foo u1(.x(P));
endmodule
