package pk;
  virtual class c;
    typedef int unsigned t_t;
    function int f(t_t x);
      return x;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
