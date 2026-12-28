package pk;
  typedef logic t_t;
endpackage

interface ifc;
  import pk::*;
  t_t v;
endinterface

module top (input logic d, output logic q);
  ifc u ();
  assign u.v = d;
  assign q = u.v;
endmodule
