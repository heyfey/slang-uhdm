module top ();
  interface class ic;
    typedef int T;
  endclass
  class jc;
    function ic::T g();
      return 0;
    endfunction
  endclass
endmodule
