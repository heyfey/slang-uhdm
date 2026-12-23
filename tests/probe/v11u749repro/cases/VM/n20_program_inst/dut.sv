program pr ();
  interface class ic;
    typedef logic [1:0] T;
  endclass
  class C;
    function ic::T g(ic::T a);
      return a;
    endfunction
  endclass
endprogram
module top ();
  pr p0 ();
endmodule
