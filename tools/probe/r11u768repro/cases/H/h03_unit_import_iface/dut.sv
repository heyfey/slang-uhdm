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
import up::*;
interface ifc;
endinterface
module top;
  ifc i();
endmodule
