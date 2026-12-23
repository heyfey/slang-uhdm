package p;
  interface class ic;
    typedef logic [5:0] T;
  endclass
endpackage
module top ();
  interface class ic;
    typedef int T;
  endclass
  class C;
    function void f(ic::T a);
    endfunction
  endclass
endmodule
