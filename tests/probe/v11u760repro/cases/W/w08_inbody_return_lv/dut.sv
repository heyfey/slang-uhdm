package pk;
  virtual class c;
    typedef logic [7:0] t_t;
    function t_t f();
      return 1;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
