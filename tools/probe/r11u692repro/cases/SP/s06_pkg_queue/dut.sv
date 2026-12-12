package pk;
  typedef int sv_q_t[$];
endpackage
module top; pk::sv_q_t q; initial q.push_back(1); endmodule
