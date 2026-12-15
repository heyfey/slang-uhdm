module top ();
  interface class ic;
    typedef int T;
  endclass
  class C;
    function void f(ic::T a = 7);
    endfunction
  endclass
endmodule
