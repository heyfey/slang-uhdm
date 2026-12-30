module top(input logic a, output logic b);
  parameter [3:0] P = 'd2;
  foo #(.W(P)) u1(.x(a));
endmodule
