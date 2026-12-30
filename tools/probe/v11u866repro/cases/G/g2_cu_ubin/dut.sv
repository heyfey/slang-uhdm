module top(input logic a, output logic b);
  parameter P = 'b101;
  foo u1(.x(P));
endmodule
