package p_pkg;
  parameter int unsigned D = 128;
  parameter bit [D-1:0] P = D'(1'b1) << 7 | D'(1'b1) << 2 | 1;
endpackage
module top (output logic [31:0] o);
  import p_pkg::*;
  assign o = D;
endmodule
