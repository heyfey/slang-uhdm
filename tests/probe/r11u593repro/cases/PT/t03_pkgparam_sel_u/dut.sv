package fp;
  parameter int FW = 2;
endpackage
program p import fp::*; (input logic [7:0] a, output logic [2:0] q);
  assign q = a[FW +: 3];
endprogram
