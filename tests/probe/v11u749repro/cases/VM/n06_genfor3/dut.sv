module top ();
  for (genvar i = 0; i < 3; i++) begin : g
    interface class ic;
      typedef logic [3:0] T;
    endclass
    class C;
      function void f(ic::T a);
      endfunction
    endclass
  end
endmodule
