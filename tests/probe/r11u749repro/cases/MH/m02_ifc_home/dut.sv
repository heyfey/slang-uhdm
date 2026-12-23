interface top ();
  interface class ic;
    typedef int T;
  endclass
  class C;
    function void g(ic::T a);
    endfunction
  endclass
endinterface
module m ();
  top u ();
endmodule
