package p;
  typedef logic [2-1:0] v_t;
endpackage
package q;
  import p::*;
  typedef logic [11:0] v_t;
endpackage
module dut(input q::v_t x, output logic y);
  assign y = x[0];
endmodule
