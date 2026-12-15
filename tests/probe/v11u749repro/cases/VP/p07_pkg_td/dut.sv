package p;
  typedef int T;
  virtual class C;
    pure virtual function void f(T a);
  endclass
endpackage
module top ();
  import p::*;
endmodule
