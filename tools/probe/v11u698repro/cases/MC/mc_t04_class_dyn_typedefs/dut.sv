package pk;
  typedef logic [3:0] n_t;
  class pc;
    typedef n_t pq_t[$];
    typedef int pd_t[];
    pq_t q;
    pd_t d;
  endclass
endpackage
class base;
  typedef enum logic [1:0] { A, B, C } e_t;
  typedef struct packed { logic [2:0] f; logic g; } s_t;
  typedef e_t eq_t[$];
  typedef s_t sd_t[];
  typedef byte as_t[string];
  typedef logic [7:0] ai_t[int];
  typedef int d2_t[][];
  typedef shortint f_t[4];
  eq_t eq;
  sd_t sd;
  as_t as;
  ai_t ai;
  d2_t d2;
  f_t ff;
endclass
class derived extends base;
  typedef base::e_t deq_t[$];
  deq_t dq;
endclass
module top;
  initial begin
    derived p = new;
    pk::pc c = new;
  end
endmodule
