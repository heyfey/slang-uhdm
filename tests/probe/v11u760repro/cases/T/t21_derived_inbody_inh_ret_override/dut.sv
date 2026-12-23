package pk;
  virtual class b;
    typedef logic [7:0] t_t;
    pure virtual function t_t f();
  endclass
  class c extends b;
    virtual function t_t f();
      return 1;
    endfunction
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
