package p;
  typedef int T;
endpackage
module top ();
  import p::*;
  virtual class C;
    pure virtual function void f(T a);
  endclass
endmodule
