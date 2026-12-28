package pk;
  typedef logic t_t;
endpackage

module top (input logic d, output logic q);
  class C;
    pk::t_t x;
  endclass
  assign q = d;
endmodule
