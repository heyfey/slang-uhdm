module top #(parameter P = 1) ();
  if (P) begin : g
    interface class ic;
      typedef int T;
    endclass
    class C;
      function void f(ic::T a);
      endfunction
    endclass
  end else begin : h
    interface class ic;
      typedef logic [1:0] T;
    endclass
    class C;
      function void f(ic::T a);
      endfunction
    endclass
  end
endmodule
