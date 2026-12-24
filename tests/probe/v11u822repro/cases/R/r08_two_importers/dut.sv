package p_pkg;
  parameter int unsigned D = 128;
  parameter bit [D-1:0] P = D'(1'b1) << 7;
endpackage
module a (output logic [31:0] o);
  import p_pkg::*;
  assign o = D;
endmodule
module top (output logic [31:0] o, output logic [31:0] o2);
  import p_pkg::*;
  a u (.o(o2));
  assign o = D;
endmodule
