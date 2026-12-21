package up;
  class q #(type T=int);
  endclass
  class rt;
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
  int x;
endpackage
module top;
  int y;
  initial y = ap::x;
endmodule
