// § impCopyMemberTdBareCopy826 does not reach a member of a NESTED struct
// (i_t.c): golden copies it bare too, ours keeps c_pkg::c_t (residue).
package c_pkg;
  typedef logic [1:0] c_t;
  typedef struct packed {
    c_t   c;
    logic v;
  } i_t;
  typedef struct packed {
    i_t   i;
    c_t   d;
  } s_t;
  parameter s_t NULLV = '{default: '0};
endpackage
module top (output logic o);
  import c_pkg::*;
  assign o = 1'b0;
endmodule
