module top ();
  if (1) begin : g1
    if (1) begin : g2
      interface class ic;
        typedef int T;
      endclass
      class C;
        function void f(ic::T a);
        endfunction
      endclass
    end
  end
endmodule
