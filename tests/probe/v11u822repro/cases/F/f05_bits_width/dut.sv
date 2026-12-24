package p_pkg;
  typedef logic [127:0] t_t;
  parameter bit [127:0] P = $bits(t_t)'(1'b1) << 7;
endpackage
module top (output logic [31:0] o);
  import p_pkg::*;
  assign o = 0;
endmodule
