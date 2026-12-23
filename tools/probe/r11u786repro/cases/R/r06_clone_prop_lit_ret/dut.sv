// pass 786 grid R: vg01 with a callee returning a literal (not its formal)
package p;
  function int f(int a); $display(a); return 7; endfunction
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
  class D;
    C c;
    function int h(); c = new; return c.g(); endfunction
  endclass
endpackage
module top;
  import s::*;
  D d;
  initial begin d = new; $display(d.h()); end
endmodule
