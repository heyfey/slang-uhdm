package up;
  class q #(type T=int);
  endclass
  class rt;
    typedef q#(int) q_t;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    rt::q_t rq;
  endfunction
endpackage
package ap;
  import up::*;
  int x;
endpackage
package bp;
  import up::*;
  int x;
endpackage
package cp;
  import up::*;
  int x;
endpackage
module top;
  int y;
  initial y = ap::x + bp::x + cp::x;
endmodule
