package pk;
  typedef bit [3:0] t_t;
endpackage

module top (input pk::t_t d, output pk::t_t q);
  assign q = d;
endmodule
