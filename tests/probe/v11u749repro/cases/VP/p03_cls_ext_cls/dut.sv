module top ();
  virtual class B;
    typedef int T;
  endclass
  virtual class C extends B;
    pure virtual function void f(T a);
  endclass
endmodule
