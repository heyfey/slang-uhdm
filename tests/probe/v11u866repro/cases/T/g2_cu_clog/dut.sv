module top(input logic a, output logic b);
  parameter P = $clog2(16);
  foo u1(.x(P));
endmodule
