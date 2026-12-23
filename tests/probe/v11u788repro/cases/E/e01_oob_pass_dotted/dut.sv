// § hierBaseKeepsOwnFormal788
// pass 786's r02 with the actual a dotted read of the method's formal: `f(w.len())`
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
module top;
  import s::*;
  D d;
  initial begin d = new; $display(d.h()); end
endmodule
