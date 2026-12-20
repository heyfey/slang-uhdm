package pk;
  class b;
    int x;
  endclass
  class c extends b;
    typedef int t_t;
    extern function t_t f();
  endclass
  function c::t_t c::f();
    return 1;
  endfunction
endpackage
module top;
  import pk::*;
  c h;
endmodule
