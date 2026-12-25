// § impCopyMemberTdBareCopy826: the import copy's member typed by a package
// typedef with literal bounds binds a bare `c_t` copy.
package c_pkg;
  typedef logic [1:0] c_t;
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
