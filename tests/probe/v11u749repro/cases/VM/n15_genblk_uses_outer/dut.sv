module top ();
  interface class ic;
    typedef logic [3:0] T;
  endclass
  if (1) begin : g
    class C;
      function void f(ic::T a);
      endfunction
    endclass
  end
endmodule
