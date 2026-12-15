package p;
  class D;
  endclass
  interface class ic;
    typedef real T;
  endclass
  class C;
    function void f(ic::T a);
    endfunction
  endclass
endpackage
module top ();
  import p::*;
endmodule
