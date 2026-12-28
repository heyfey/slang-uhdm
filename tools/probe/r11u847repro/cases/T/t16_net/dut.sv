package pk;
  typedef logic t_t;
endpackage

module top (input logic d, output logic q);
  wire pk::t_t w;
  assign w = d;
  assign q = w;
endmodule
