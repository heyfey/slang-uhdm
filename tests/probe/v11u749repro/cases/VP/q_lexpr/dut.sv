module top ();
  virtual class C;
    typedef logic [2*2-1:0] T;
    pure virtual function void f(T a);
  endclass
endmodule
