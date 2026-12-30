module bar(input logic [7:0] x); endmodule
module top(input logic a, output logic b);
  parameter P = 'hA;
  bar u1(.x(P));
endmodule
