package pk;
  virtual class c;
    typedef logic [1:0][3:0] t_t;
    pure virtual function t_t f();
  endclass
endpackage
module top;
  import pk::*;
  c h;
endmodule
