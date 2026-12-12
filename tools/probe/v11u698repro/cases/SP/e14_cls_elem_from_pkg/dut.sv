package pk; typedef logic [3:0] n_t; endpackage
class types;
  typedef pk::n_t q_t[$];
  q_t q;
endclass
module top; initial begin types p = new; end endmodule
