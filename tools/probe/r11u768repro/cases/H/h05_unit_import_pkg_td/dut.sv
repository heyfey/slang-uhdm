package up;
  class q #(type T=int);
  endclass
  typedef q#(int) q_t;
  class comp;
    extern function new();
  endclass
  function comp::new();
    q_t rq;
  endfunction
endpackage
import up::*;
module top;
  comp c;
  initial c = new;
endmodule
