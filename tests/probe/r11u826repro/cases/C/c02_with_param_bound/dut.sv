// § impCopyMemberTdBareCopy826: beside a member whose typedef has a
// parameter bound (copied bare by § paramCloneImportedCopy already).
package c_pkg;
  parameter int unsigned W = 3;
  typedef logic [W-1:0] w_t;
  typedef logic [1:0] c_t;
  typedef struct packed {
    w_t   w;
    logic v;
    c_t   c;
  } s_t;
  parameter s_t NULLV = '{w: 3'b101, v: 1'b0, c: 2'b10};
endpackage
module top (output logic o);
  import c_pkg::*;
  assign o = 1'b0;
endmodule
