module top ();
  virtual class C;
    typedef bit [3:0][1:0] T;
    pure virtual function void f(T a);
  endclass
endmodule
