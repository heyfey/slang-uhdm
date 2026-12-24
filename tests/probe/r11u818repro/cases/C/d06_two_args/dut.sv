package p;
  function int f(int a, int b); $display(a); return a + b; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    int w;
    extern function int g();
    function int f(int a, int b); return a; endfunction
  endclass
  function int C::g(); return f(v, w); endfunction
endpackage
module top;
  import q::*;
  C c;
  initial begin c = new; $display(c.g()); end
endmodule
