class shared#(type T=int); T value; endclass
class pair#(type A=int, type B=byte); A first; B second; endclass
class types;
  typedef int x_t;
  typedef logic [7:0] v_t;
  typedef struct packed { logic [3:0] a; logic b; } s_t;
  typedef x_t q_t[$];
  typedef shared#(x_t) shx_t;
  typedef shared#(x_t) shx2_t;
  typedef shared#(v_t) shv_t;
  typedef shared#(q_t) shq_t;
  typedef pair#(s_t, x_t) pr_t;
  typedef shared#(int) shi_t;
endclass
class pool;
  types::shx_t a;
  types::shx2_t b;
  types::shv_t c;
  types::shq_t d;
  types::pr_t e;
  types::shi_t f;
endclass
module top; initial begin pool p = new; end endmodule
