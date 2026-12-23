package p1;
  parameter logic [2:0] D = 3'({3'({3'h1})});
endpackage
module dut (output logic [2:0] q);
  import p1::*;
  parameter logic [2:0] P = D;
  assign q = P;
endmodule
