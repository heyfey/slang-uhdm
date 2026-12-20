package pk;
  virtual class c;
    typedef int unsigned t_t;
    function t_t f();
      return 1;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
