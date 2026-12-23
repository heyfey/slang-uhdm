module top ();
  interface class ic;
    typedef int T;
  endclass
  class Zc;
    function void g(ic::T a);
    endfunction
  endclass
endmodule
