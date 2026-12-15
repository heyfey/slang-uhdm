package p;
  interface class I;
    typedef logic [7:0] T;
    pure virtual function void f(T a, T b);
  endclass
endpackage
module m ();
  import p::*;
  class C implements I;
    virtual function void f(I::T a, I::T b);
    endfunction
  endclass
endmodule
module top ();
  m u0 ();
  m u1 ();
endmodule
