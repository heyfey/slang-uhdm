package pk;
  typedef logic t_t;
endpackage

module top (input logic d, output logic q);
  var pk::t_t v;
  assign v = d;
  assign q = v;
endmodule
