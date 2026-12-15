interface ifc ();
  typedef int T;
  virtual class C;
    pure virtual function void f(T a);
  endclass
endinterface
module top ();
  ifc i0 ();
endmodule
