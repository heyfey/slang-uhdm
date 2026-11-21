package p1;
  parameter logic [7:0] X = {2'b01, 2'b10};
endpackage
module dut (output logic [7:0] q, output logic [7:0] r);
  import p1::*;
  assign q = X;
  assign r = p1::X;
endmodule
