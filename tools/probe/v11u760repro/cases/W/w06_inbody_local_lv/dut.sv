package pk;
  virtual class c;
    typedef logic [7:0] t_t;
    function int f();
      t_t v;
      v = 1;
      return v;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
