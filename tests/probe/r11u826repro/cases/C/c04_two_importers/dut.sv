// § impCopyMemberTdBareCopy826: two importing modules, each with its copy.
package c_pkg;
  typedef logic [3:0] c_t;
  typedef struct packed {
    logic v;
    c_t   c;
  } s_t;
  parameter s_t NULLV = '{v: 1'b1, c: 4'h3};
endpackage
module sub import c_pkg::*; (output logic o);
  assign o = 1'b1;
endmodule
module top import c_pkg::*; (output logic o);
  sub u0 (.o(o));
endmodule
