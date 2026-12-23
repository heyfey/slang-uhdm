module top ();
  interface class ic;
    typedef logic [3:0] T;
  endclass
  class jc;
    function void f(ic::T a);
    endfunction
  endclass
endmodule
