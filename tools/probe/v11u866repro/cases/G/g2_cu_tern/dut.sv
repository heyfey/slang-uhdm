module top(input logic a, output logic b);
  parameter P = 1'b1 ? 3'd4 : 3'd2;
  foo u1(.x(P));
endmodule
