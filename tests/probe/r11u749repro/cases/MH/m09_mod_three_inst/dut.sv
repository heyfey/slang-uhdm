module sub ();
  interface class ic;
    typedef int T;
  endclass
  class C;
    function void g(ic::T a);
    endfunction
  endclass
endmodule
module top ();
  sub u1 ();
  sub u2 ();
  sub u3 ();
endmodule
