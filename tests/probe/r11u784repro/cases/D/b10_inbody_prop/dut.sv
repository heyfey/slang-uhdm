// pass 784 grid D: b06 with the method defined in the class body
package p;
  function int f(int a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    function int g(); return f(v); endfunction
  endclass
endpackage
module top;
  import q::*;
  C c;
endmodule
