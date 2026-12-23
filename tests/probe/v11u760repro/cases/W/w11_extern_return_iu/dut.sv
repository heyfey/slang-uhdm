package pk;
  virtual class c;
    typedef int unsigned t_t;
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
