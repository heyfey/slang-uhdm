module top ();
  interface class ic;
    typedef int T;
  endclass
  class ib;
    function void f(ic::T a);
    endfunction
  endclass
endmodule
