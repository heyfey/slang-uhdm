package pk;
  virtual class c;
    typedef int unsigned t_t;
    pure virtual function t_t f();
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
