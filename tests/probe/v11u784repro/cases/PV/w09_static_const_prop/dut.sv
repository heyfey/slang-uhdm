// § oobClsPropActualShares784 verifier grid PV: b06 with the property `static const int v = 4;`
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    static const int v = 4;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
