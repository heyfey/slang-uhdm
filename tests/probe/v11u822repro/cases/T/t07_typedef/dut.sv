package p_pkg;
  parameter int unsigned D = 128;
  typedef logic [127:0] w_t;
  parameter w_t P = D'(1'b1) << 7;
endpackage
module top (output logic [31:0] o);
  import p_pkg::*;
  assign o = D;
endmodule
