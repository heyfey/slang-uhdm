package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
package p2;
  import p1::*;
  export p1::*;
  parameter logic [3:0] Z = X;
endpackage
module dut (output logic [3:0] q, output logic [3:0] r);
  import p2::*;
  assign q = Z;
  assign r = p2::Z;
endmodule
