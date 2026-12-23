// § hierBaseKeepsOwnFormal788
// e01 one import level deeper (t imports s imports q imports p)
package p;
  function int f(int a); $display(a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    extern function int g(string w);
  endclass
  function int C::g(string w); return f(w.len()); endfunction
endpackage
package s;
  import q::*;
  class D;
    C c;
    function int h(); c = new; return c.g("ab"); endfunction
  endclass
endpackage
package t;
  import s::*;
  class E;
    D d;
  endclass
endpackage
module top;
  import t::*;
  E e;
endmodule
