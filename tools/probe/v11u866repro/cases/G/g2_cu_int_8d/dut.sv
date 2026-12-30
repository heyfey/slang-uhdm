module top(input logic a, output logic b);
  parameter int P = 8'd3;
  foo u1(.x(P));
endmodule
