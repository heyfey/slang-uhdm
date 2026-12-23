// pass 784 grid D: b06 with the callee returning a decimal literal
package p;
  function int f(int a); return 3; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
