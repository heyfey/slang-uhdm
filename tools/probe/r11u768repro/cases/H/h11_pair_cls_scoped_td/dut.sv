package up;
  class q #(type T=int);
  endclass
  class rt;
    typedef q#(int) q_t;
  endclass
  typedef q#(int) pq_t;
  class comp;
    extern function new();
  endclass
  function comp::new();
    rt::q_t rq;
  endfunction
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
