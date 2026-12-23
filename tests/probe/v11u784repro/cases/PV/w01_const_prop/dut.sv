// § oobClsPropActualShares784 verifier grid PV: b06 with the property a const with an initializer (`const int v = 3;`)
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    const int v = 3;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
