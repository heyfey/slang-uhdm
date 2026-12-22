// pass 784 verifier grid PV: b06 with the actual a parameter of a parameterized class (`P`)
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C #(int P = 2);
    int v;
    extern function int g();
  endclass
  function int C::g(); return f(P); endfunction
endpackage
module top;
  import q::*;
  C #() c;
endmodule
