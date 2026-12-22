package p;
  function int f(int a);
    return a;
  endfunction
  class C;
    int v;
    static int s;
    extern function int g();
    extern function int h();
    extern function int k(int x);
  endclass
  function int C::g();
    return f(v);
  endfunction
  function int C::h();
    return f(s);
  endfunction
  function int C::k(int x);
    return f(x) + f(v);
  endfunction
endpackage
package q;
  import p::*;
endpackage
package r;
  import q::*;
  import p::*;
endpackage
module top;
  import q::*;
  p::C c;
  initial begin
    c = new;
    $display(c.g(), c.h(), c.k(1));
  end
endmodule
