package up;
  class q #(type T = int);
  endclass
  class pl;
  endclass
  class rt;
    typedef q#(int) q_t;
    typedef int unsigned cnt_t;
    typedef logic [3:0] nib_t;
    typedef enum {E0, E1} e_t;
    typedef struct packed {logic a; logic [2:0] b;} s_t;
    typedef pl c_t;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    rt::q_t lv;
  endfunction
endpackage
module m2;
  import up::*;
  comp c;
endmodule
module top;
  import up::*;
  comp c;
  m2 u();
endmodule
