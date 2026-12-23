package up;
  class rt;
    typedef int unsigned cnt_t;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    rt::cnt_t n;
  endfunction
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
