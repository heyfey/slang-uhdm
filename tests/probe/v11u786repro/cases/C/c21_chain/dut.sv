package p;
  function int f(int a); $display(a); return a; endfunction
  function int f2(int a, int b); $display(a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
package s;
  import q::*;
  class D0;
    C c;
    function int h(); c = new; return c.g(); endfunction
  endclass
endpackage
package t;
  import s::*;
  import q::*;
  class E;
    D0 d;
    function int k(); d = new; return d.h(); endfunction
  endclass
endpackage
module top;
  import t::*;
  E e;
  initial begin e = new; $display(e.k()); end
endmodule
