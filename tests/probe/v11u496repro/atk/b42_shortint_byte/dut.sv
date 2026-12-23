package p1;
  parameter byte B = {4'h1, 4'h2};
  parameter shortint S = {B, 8'h34};
endpackage
module dut (output logic [15:0] q, output logic [7:0] r);
  import p1::*;
  assign q = S;
  assign r = B;
endmodule
