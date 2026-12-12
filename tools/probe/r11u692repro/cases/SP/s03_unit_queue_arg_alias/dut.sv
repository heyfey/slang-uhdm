class shared#(type T=int); T value; endclass
class types;
  typedef int sv_q_t[$];
  typedef shared#(sv_q_t) shared_q_t;
endclass
class pool;
  typedef types::shared_q_t table_q_t;
  table_q_t rq;
endclass
module top; initial begin pool p = new; end endmodule
