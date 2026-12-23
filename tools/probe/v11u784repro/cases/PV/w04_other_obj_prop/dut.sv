// pass 784 verifier grid PV: b06 with the actual a property of another object (`h.v`, h a class-typed property)
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    C h;
    extern function int g();
  endclass
  function int C::g(); return f(h.v); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
