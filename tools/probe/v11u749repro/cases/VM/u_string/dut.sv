package p;
  class D;
  endclass
  interface class ic;
    typedef string T;
  endclass
  class C;
    function void f(ic::T a);
    endfunction
  endclass
endpackage
module top ();
  import p::*;
endmodule
