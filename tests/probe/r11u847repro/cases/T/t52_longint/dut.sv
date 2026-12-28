package pk;
  typedef longint t_t;
endpackage

module top (input pk::t_t d, output pk::t_t q);
  assign q = d;
endmodule
