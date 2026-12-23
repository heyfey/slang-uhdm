// pass 784 verifier grid PV: b06 with the actual an element of an array property (`q2[1]`)
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int q2[2];
    extern function int g();
  endclass
  function int C::g(); return f(q2[1]); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
