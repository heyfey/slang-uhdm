module top ();
  virtual class C #(int W = 4);
    typedef logic [W-1:0] T;
    pure virtual function void f(T a);
  endclass
endmodule
