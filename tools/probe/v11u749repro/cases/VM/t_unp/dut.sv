module top ();
  class D;
  endclass
  interface class ic;
    typedef int T [2];
  endclass
  class C;
    function void f(ic::T a);
    endfunction
    function ic::T g();
      ic::T r;
      return r;
    endfunction
  endclass
endmodule
