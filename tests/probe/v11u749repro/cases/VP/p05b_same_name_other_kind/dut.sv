module top ();
  virtual class B;
    typedef int T;
  endclass
  virtual class C extends B;
    typedef logic [3:0] T;
    pure virtual function void f(T a);
  endclass
endmodule
