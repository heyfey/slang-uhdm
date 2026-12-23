package p;
  parameter int W = 3;
  typedef logic [W-1:0] s_t;
endpackage
package q;
  import p::*;
  typedef logic [11:0] s_t;
endpackage
module dut(input q::s_t x, output logic y);
  assign y = x[0];
endmodule
