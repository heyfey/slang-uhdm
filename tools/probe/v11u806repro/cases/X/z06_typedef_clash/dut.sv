package pa;
  typedef logic [3:0] T;
  parameter int M = 2;
endpackage
package pb;
  typedef logic [7:0] T;
endpackage
module dut import pa::*; import pb::T; (output T o);
  assign o = M;
endmodule
