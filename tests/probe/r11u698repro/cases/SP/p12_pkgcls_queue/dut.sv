package pk;
class types;
  typedef int sv_q_t[$];
  sv_q_t q;
endclass
endpackage
module top; initial begin pk::types p = new; end endmodule
