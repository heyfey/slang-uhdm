package pk;
  typedef logic t_t;
endpackage

module top import pk::*; (input t_t d, output t_t q);
  assign q = d;
endmodule
