module top ();
  interface class ic;
    typedef int T;
  endclass
  class jc;
    function void f(ic::T a);
    endfunction
  endclass
endmodule
