package pk;
  typedef logic [3:0] n_t;
  class pc;
    typedef n_t q_t[$];
    q_t q;
  endclass
endpackage
module top; initial begin pk::pc c = new; end endmodule
