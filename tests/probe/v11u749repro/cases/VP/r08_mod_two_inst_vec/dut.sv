module m ();
  virtual class C;
    typedef bit [5:0] T;
    pure virtual function void f(T a);
    pure virtual task t(output T b);
  endclass
endmodule
module top ();
  m u0 ();
  m u1 ();
endmodule
