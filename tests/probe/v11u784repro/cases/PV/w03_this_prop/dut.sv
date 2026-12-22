// § oobClsPropActualShares784 verifier grid PV: b06 with the actual written `this.v` (golden keeps the call)
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    extern function int g();
  endclass
  function int C::g(); return f(this.v); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
