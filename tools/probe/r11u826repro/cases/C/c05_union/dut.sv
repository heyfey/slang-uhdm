// § impCopyMemberTdBareCopy826 in the union builder: the name is golden's;
// the `'0` default's size (golden 32, ours -1) is another cause.
package c_pkg;
  typedef logic [1:0] c_t;
  typedef union packed {
    c_t         c;
    logic [1:0] v;
  } s_t;
  parameter s_t NULLV = '{default: '0};
endpackage
module top (output logic o);
  import c_pkg::*;
  assign o = 1'b0;
endmodule
