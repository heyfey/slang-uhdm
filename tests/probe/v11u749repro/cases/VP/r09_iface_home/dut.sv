interface ifc ();
  virtual class C;
    typedef logic [2:0] T;
    pure virtual function void f(T a);
  endclass
endinterface
module top ();
  ifc i0 ();
endmodule
