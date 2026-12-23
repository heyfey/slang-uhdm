package p;
  function int f(int a); $display(a); return a; endfunction
  function int f2(int a, int b); $display(a); return a; endfunction
endpackage
package q;
  import p::*;
  class BB;
    int u;
  endclass
  class C extends BB;
    int w;
    extern function int g();
  endclass
  function int C::g(); return f(u); endfunction
endpackage
package s;
  import q::*;
  class D0;
    C c;
    function int h(); c = new; return c.g(); endfunction
  endclass
endpackage
module top;
  import s::*;
  D0 d0;
  initial begin
    d0 = new; $display(d0.h());
  end
endmodule
