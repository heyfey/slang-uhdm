module ma ();
  interface class ic;
    typedef int T;
  endclass
  class C;
    function void f(ic::T a);
    endfunction
  endclass
endmodule
module mb ();
  interface class jc;
    typedef logic [5:0] T;
  endclass
  class D;
    function void f(jc::T a);
    endfunction
  endclass
endmodule
module top ();
  ma u0 ();
  mb u1 ();
endmodule
