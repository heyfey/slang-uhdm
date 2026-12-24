package p_pkg;
  parameter int unsigned D = 128;
  parameter bit [D-1:0] P = D'(1'b1) << 7;
  parameter bit [D-1:0] P2 = D'(1'b1) << 3;
  parameter bit [63:0] P3 = 64'(1'b1) << 3;
endpackage
module top (output logic [31:0] o);
  import p_pkg::*;
  assign o = D;
endmodule
