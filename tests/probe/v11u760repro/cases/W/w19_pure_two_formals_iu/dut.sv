package pk;
  virtual class c;
    typedef int unsigned t_t;
    pure virtual function int f(t_t x, t_t y);
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
