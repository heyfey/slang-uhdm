// pass 784 grid D: b01 with the callee in another package, imported by the class's package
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
module top;
endmodule
