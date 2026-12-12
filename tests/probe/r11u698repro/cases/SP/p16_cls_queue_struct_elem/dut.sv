class types;
  typedef struct packed { logic [3:0] a; } s_t;
  typedef s_t sv_q_t[$];
  sv_q_t q;
endclass
module top; initial begin types p = new; end endmodule
