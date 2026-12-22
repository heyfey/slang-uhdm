// § oobClsPropActualShares784 verifier grid PV: b06 with the class and its out-of-body method declared in a module (golden keeps the call)
package p;
  function int f(int a); return a; endfunction
endpackage
module top;
  import p::*;
  class C;
    int v;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
  C c;
endmodule
