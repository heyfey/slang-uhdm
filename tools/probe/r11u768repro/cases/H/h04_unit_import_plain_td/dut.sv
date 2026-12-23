package up;
  class e;
  endclass
  class rt;
    typedef e q_t;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    rt::q_t rq;
  endfunction
endpackage
import up::*;
module top;
  comp c;
  initial c = new;
endmodule
