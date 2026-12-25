// § impCopyMemberTdBareCopy826 does not reach a typedef of a typedef
// (d_t = c_t): golden names it bare `d_t`, ours `c_pkg::d_t` (residue).
package c_pkg;
  typedef logic [1:0] c_t;
  typedef c_t d_t;
  typedef struct packed {
    d_t   c;
    logic v;
  } s_t;
  parameter s_t NULLV = '{default: '0};
endpackage
module sub (output logic o);
  import c_pkg::*;
  assign o = NULLV.v;
endmodule
module top (output logic o);
  sub u0 (.o(o));
endmodule
