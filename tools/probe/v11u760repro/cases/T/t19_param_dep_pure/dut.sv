package pk;
  virtual class c #(int W = 8);
    typedef logic [W-1:0] t_t;
    pure virtual function t_t f();
  endclass
endpackage
module top;
  import pk::*;
  c #(4) h;
endmodule
