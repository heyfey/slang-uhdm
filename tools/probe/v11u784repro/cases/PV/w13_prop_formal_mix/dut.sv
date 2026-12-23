// pass 784 verifier grid PV: a two-formal callee that returns its SECOND formal, called `f2(k, v)` (the property handed back from the second place)
package p;
  function int f2(int a, int b); return b; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    extern function int g(int k);
  endclass
  function int C::g(int k); return f2(k, v); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
