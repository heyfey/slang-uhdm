package up;
  class e;
  endclass
  class rt;
    typedef e q_t[$];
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
  class mycomp extends comp;
  endclass
endpackage
module top;
  ap::mycomp c;
  initial c = new;
endmodule
