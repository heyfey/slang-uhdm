module top ();
  interface class ic;
    typedef logic [3:0] T;
  endclass
  class C implements ic;
    function void g(input ic::T a, ic::T b);
    endfunction
  endclass
endmodule
