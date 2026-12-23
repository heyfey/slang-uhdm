// § oobClsPropActualShares784 verifier grid PV: two classes, each with an out-of-body method passing its own property to the same callee
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    extern function int g();
  endclass
  class E;
    int w;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
  function int E::g(); return f(w); endfunction
endpackage
module top;
  import q::*;
  C c;
  E e;
endmodule
