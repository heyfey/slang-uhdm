// pass 784 grid D: b06 with the property declared in a base class
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class B;
    int v;
  endclass
  class C extends B;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
module top;
  import q::*;
  C c;
endmodule
