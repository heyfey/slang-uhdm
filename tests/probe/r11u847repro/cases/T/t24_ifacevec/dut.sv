package pk;
  typedef logic [3:0] t_t;
endpackage

interface ifc;
  pk::t_t v;
endinterface

module top (input logic d, output logic q);
  ifc u ();
  assign u.v = {4{d}};
  assign q = u.v[0];
endmodule
