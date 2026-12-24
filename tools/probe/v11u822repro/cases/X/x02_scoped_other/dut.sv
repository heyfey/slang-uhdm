package q_pkg;
  parameter int unsigned D = 128;
endpackage
package p_pkg;
  import q_pkg::*;
  parameter bit [127:0] P = q_pkg::D'(1'b1) << 7;
endpackage
module top (output logic [31:0] o);
  import p_pkg::*;
  assign o = 0;
endmodule
