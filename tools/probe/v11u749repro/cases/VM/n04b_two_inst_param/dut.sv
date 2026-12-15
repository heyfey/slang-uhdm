module m #(parameter int W = 4) ();
  interface class ic;
    typedef logic [W-1:0] T;
  endclass
  class C;
    function void f(ic::T a);
    endfunction
  endclass
  C c;
endmodule
module top ();
  m #(4) u0 ();
  m #(8) u1 ();
endmodule
