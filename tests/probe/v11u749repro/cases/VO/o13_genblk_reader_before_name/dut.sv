module top ();
  interface class zz;
    typedef int T;
  endclass
  if (1) begin : g
    class aa;
      function void f(zz::T a);
      endfunction
    endclass
  end
endmodule
