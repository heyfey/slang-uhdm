// pass 784 grid D: b06 with the property declared static
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    static int v;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
