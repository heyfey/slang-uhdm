package p;
  virtual class C;
    typedef int T;
    pure virtual function void f(T a);
  endclass
endpackage
module top ();
  import p::*;
endmodule
