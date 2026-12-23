interface top ();
  if (1) begin : g
    interface class ic;
      typedef int T;
    endclass
    class C;
      function void g(ic::T a);
      endfunction
    endclass
  end
endinterface
module m ();
  top u ();
endmodule
