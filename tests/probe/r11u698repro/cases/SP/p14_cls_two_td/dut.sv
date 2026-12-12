class types;
  typedef int sv_q_t[$];
  typedef shortint sv_d_t[];
  sv_q_t q;
  sv_d_t d;
endclass
module top; initial begin types p = new; end endmodule
