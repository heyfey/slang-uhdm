module top(input logic a, output logic b);
  parameter P = 4'hA;
  foo #(.W(P)) u1(.x(a));
endmodule
