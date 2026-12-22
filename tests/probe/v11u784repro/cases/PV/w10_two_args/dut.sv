// § oobClsPropActualShares784 verifier grid PV: a two-formal callee `return a;` called with a property and a formal (`f2(v, k)`)
package p;
  function int f2(int a, int b); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    extern function int g(int k);
  endclass
  function int C::g(int k); return f2(v, k); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
