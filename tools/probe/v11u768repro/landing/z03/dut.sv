package up;
  class q #(type T = int);
  endclass
  class rt;
    typedef q#(int) q_t;
    typedef int unsigned cnt_t;
    typedef logic [3:0] nib_t;
  endclass
  class comp;
    extern function new();
    extern function void run();
  endclass
  function comp::new();
    rt::q_t rq;
    rt::cnt_t n;
  endfunction
  function void comp::run();
    rt::nib_t nb;
    rt::q_t other;
  endfunction
endpackage
interface bus;
  import up::*;
  comp c;
endinterface
module top;
  import up::*;
  comp c;
  bus b();
  initial c = new;
endmodule
