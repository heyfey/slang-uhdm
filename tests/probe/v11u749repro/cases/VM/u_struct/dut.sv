package p;
  class D;
  endclass
  interface class ic;
    typedef struct packed { logic [1:0] x; } T;
  endclass
  class C;
    function void f(ic::T a);
    endfunction
  endclass
endpackage
module top ();
  import p::*;
endmodule
