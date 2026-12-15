package p;
  class D;
  endclass
  interface class ic;
    typedef reg [2:0] T;
  endclass
  class C;
    function void f(ic::T a);
    endfunction
  endclass
endpackage
module top ();
  import p::*;
endmodule
