module top ();
  for (genvar i = 0; i < 3; i++) begin : g
    interface class ic;
      typedef int T;
    endclass
    class C;
      function void g(ic::T a);
      endfunction
    endclass
  end
endmodule
