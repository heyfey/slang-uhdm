package pk;
  typedef logic [3:0] t_t;
  virtual class c;
    pure virtual function t_t f();
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
