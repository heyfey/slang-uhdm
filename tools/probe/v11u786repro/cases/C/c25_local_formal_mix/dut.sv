package p;
  function int f(int a); $display(a); return a; endfunction
  function int f2(int a, int b); $display(a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    extern function int k(int x);
  endclass
  function int C::k(int x); return f(x) + f(v); endfunction
endpackage
package s;
  import q::*;
  class D0;
    C c;
    function int h(); c = new; return c.k(1); endfunction
  endclass
endpackage
module top;
  import s::*;
  D0 d0;
  initial begin d0 = new; $display(d0.h()); end
endmodule
