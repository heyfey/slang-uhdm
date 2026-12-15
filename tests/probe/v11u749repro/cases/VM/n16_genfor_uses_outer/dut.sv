module m ();
  interface class ic;
    typedef logic [3:0] T;
  endclass
  for (genvar i = 0; i < 3; i++) begin : g
    class C;
      function void f(ic::T a);
      endfunction
    endclass
  end
endmodule
module top ();
  m u0 ();
  m u1 ();
endmodule
