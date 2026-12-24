package p_pkg;
  parameter int unsigned D = 64 + 64;
  parameter bit [D-1:0] P = D'(1'b1) << 7;
endpackage
module top (output logic [31:0] o);
  import p_pkg::*;
  assign o = D;
endmodule
