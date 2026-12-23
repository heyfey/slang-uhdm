module top ();
  class D;
  endclass
  interface class ic;
    typedef reg [2:0] T;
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
