package pk;
  typedef logic t_t;
endpackage

package pf;
  pk::t_t v;
endpackage

module top (input logic d, output logic q);
  assign q = d ^ pf::v;
endmodule
