module top ();
  interface class ic;
    typedef int T;
  endclass
  class C;
    function void g();
      ic::T x;
    endfunction
  endclass
endmodule
