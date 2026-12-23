package p;
  class sh #(type T = int); T v; endclass
  class base;
    typedef sh #(int) si_t;
    typedef sh #(logic [3:0]) sl_t;
    typedef struct packed { logic a; logic b; } st_t;
    typedef enum {E0, E1} en_t;
    typedef int i_t;
    typedef int q_t [$];
  endclass
  class der extends base;
    typedef base::si_t inh_t;
    inh_t d;
  endclass
  class al;
    typedef base::si_t a_t;
    typedef base::sl_t b_t;
    typedef base::st_t c_t;
    typedef base::en_t d_t;
    typedef base::i_t e_t;
    typedef base::q_t f_t;
    a_t ma; b_t mb; c_t mc; d_t md; e_t me; f_t mf;
  endclass
  class ch;
    typedef al::a_t chain_t;
    chain_t x;
  endclass
  class self;
    typedef sh #(int) own_t;
    typedef own_t again_t;
    again_t y;
  endclass
endpackage
module top;
  import p::*;
  al h0;
  ch h1;
  self h2;
  der h3;
  for (genvar i = 0; i < 2; i++) begin : g
    al hg;
  end
endmodule
