module top(input logic a, output logic b);
  parameter P = $clog2(16);
  foo #(.W(P)) u1(.x(a));
endmodule
