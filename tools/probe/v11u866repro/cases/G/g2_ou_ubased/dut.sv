module top(input logic a, output logic b);
  parameter P = 'hA;
  foo #(.W(P)) u1(.x(a));
endmodule
