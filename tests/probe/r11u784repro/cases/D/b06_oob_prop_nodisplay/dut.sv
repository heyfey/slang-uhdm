// pass 784 grid D: an out-of-body method passes a class property to a package function `return a;` (no `$display`)
package p;
  function int f(int a); return a; endfunction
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
