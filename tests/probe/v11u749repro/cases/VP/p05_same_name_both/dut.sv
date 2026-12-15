module top ();
  virtual class B;
    typedef int T;
  endclass
  virtual class C extends B;
    typedef int T;
    pure virtual function void f(T a);
  endclass
endmodule
