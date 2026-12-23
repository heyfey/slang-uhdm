// § oobClsPropActualShares784 verifier grid PV: b06 with the property `local` and named `count`
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    local int count;
    extern function int g();
  endclass
  function int C::g(); return f(count); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
