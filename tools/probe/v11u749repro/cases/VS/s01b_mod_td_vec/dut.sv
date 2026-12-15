module top ();
  typedef logic [3:0] T;
  virtual class C;
    pure virtual function void f(T a);
  endclass
endmodule
