module bar(input logic [7:0] x); endmodule
module top(input logic a, output logic b);
  parameter [3:0] P = 'd2;
  bar u1(.x(P));
endmodule
