package p;
  function int f(int a); $display(a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    int r;
    extern function void g();
    function int f(int a); return a + 1; endfunction
  endclass
  function void C::g(); r = f(v); endfunction
endpackage
module top;
  import q::*;
  C c;
  initial begin c = new; c.g(); end
endmodule
