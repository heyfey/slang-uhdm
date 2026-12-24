package p_pkg;
  parameter int unsigned D = 128;
  parameter bit [D-1:0] P = D'(1'b1) << 7;
endpackage
module top import p_pkg::*; (output logic [31:0] o);
  assign o = D;
endmodule
