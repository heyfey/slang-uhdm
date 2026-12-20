package pk;
  virtual class c;
    typedef int unsigned t_t;
    extern function int f(t_t x);
  endclass
  function int c::f(t_t x);
    return x;
  endfunction
endpackage
module top;
  import pk::*;
  c h;
endmodule
