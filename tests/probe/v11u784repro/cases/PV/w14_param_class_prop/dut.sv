// § oobClsPropActualShares784 verifier grid PV: b06 with the class parameterized (`class C #(int P = 2)`) and the property actual
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C #(int P = 2);
    int v;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
module top;
  import q::*;
  C #() c;
endmodule
