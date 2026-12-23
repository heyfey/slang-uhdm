module top ();
  virtual class C #(int W = 4);
    typedef logic [W-1:0] int_t;
    pure virtual function void f(int_t a);
  endclass
  class D extends C #(8);
    virtual function void f(int_t a);
    endfunction
  endclass
endmodule
