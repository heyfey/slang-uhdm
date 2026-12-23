package p1;
  parameter logic [3:0] X = {3{2'b01}};
endpackage
module dut (output logic [3:0] q, output logic [3:0] r);
  import p1::*;
  assign q = X;
  assign r = p1::X;
endmodule
