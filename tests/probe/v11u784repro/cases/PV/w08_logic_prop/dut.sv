// § oobClsPropActualShares784 verifier grid PV: b06 with the property `logic [7:0] v` (an implicit conversion to the int formal)
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    logic [7:0] v;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
