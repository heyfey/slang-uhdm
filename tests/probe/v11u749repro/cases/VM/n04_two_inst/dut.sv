module m ();
  interface class ic;
    typedef logic [3:0] T;
  endclass
  class C;
    function void f(ic::T a);
    endfunction
    function ic::T g();
      return 0;
    endfunction
  endclass
  C c;
endmodule
module top ();
  m u0 ();
  m u1 ();
endmodule
