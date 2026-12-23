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
package ap;
  import up::*;
  class mycomp extends comp;
  endclass
endpackage
module top;
  ap::mycomp c;
  initial c = new;
endmodule
