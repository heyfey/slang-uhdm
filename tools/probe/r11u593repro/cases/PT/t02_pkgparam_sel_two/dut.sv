package fp;
  parameter int FW = 2;
endpackage
program p import fp::*; (input logic [7:0] a, output logic [2:0] q);
  assign q = a[FW +: 3];
endprogram
module top (input logic [7:0] x, output logic [2:0] y, z);
  p u1 (.a(x), .q(y));
  p u2 (.a(x), .q(z));
endmodule
