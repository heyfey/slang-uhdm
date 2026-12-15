module top ();
  virtual class B;
    typedef int T;
  endclass
  virtual class M extends B;
  endclass
  virtual class C extends M;
    pure virtual function void f(T a);
  endclass
endmodule
