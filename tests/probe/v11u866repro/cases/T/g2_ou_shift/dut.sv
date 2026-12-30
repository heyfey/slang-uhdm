module top(input logic a, output logic b);
  parameter P = 1 << 5;
  foo #(.W(P)) u1(.x(a));
endmodule
