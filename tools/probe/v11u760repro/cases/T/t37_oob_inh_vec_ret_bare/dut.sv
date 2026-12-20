package pk;
  class b;
    typedef logic [7:0] t_t;
  endclass
  class c extends b;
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
