// pass 784 verifier grid PV: b06 with the actual a package variable (`z` of q)
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  int z;
  class C;
    int v;
    extern function int g();
  endclass
  function int C::g(); return f(z); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
