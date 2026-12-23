// pass 784 grid D: b04 with a second package importing the class's package (the importer copy of the method)
package p;
  function int f(int a); $display(a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    extern function int g(int v);
  endclass
  function int C::g(int v); return f(v); endfunction
endpackage
package s;
  import p::*;
  import q::*;
  function int h(); C c = new; return c.g(1); endfunction
endpackage
module top;
endmodule
