// pass 786 grid R: vg01 with the actual the method's own formal
package p;
  function int f(int a); $display(a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    extern function int g(int w);
  endclass
  function int C::g(int w); return f(w); endfunction
endpackage
package s;
  import q::*;
  class D;
    C c;
    function int h(); c = new; return c.g(2); endfunction
  endclass
endpackage
module top;
  import s::*;
  D d;
  initial begin d = new; $display(d.h()); end
endmodule
