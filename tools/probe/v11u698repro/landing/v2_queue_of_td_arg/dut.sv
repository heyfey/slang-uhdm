class shared#(type T=int); T value; endclass
class pair#(type A=int, type B=byte); A first; B second; endclass
class types;
  typedef int x_t;
  typedef struct packed { logic [3:0] a; logic b; } s_t;
  typedef x_t q_t[$];
  typedef shared#(q_t) shq_t;
endclass
class pool;
  types::shq_t d;
endclass
module top; initial begin pool p = new; end endmodule
