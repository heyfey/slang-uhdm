// § impCopyMemberTdBareCopy826: the member's typedef comes from a third
// package the struct's package imports.
package b_pkg;
  typedef logic [1:0] c_t;
endpackage
package c_pkg;
  import b_pkg::*;
  typedef struct packed {
    c_t   c;
    logic v;
  } s_t;
  parameter s_t NULLV = '{c: 2'b01, v: 1'b0};
endpackage
module top (output logic o);
  import c_pkg::*;
  assign o = 1'b0;
endmodule
