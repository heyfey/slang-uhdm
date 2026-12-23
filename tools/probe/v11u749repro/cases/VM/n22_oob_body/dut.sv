module top ();
  interface class ic;
    typedef int T;
  endclass
  class C;
    extern function void f(ic::T a);
  endclass
  function void C::f(ic::T a);
  endfunction
endmodule
