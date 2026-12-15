module top ();
  interface class aa;
    typedef int T;
  endclass
  if (1) begin : g
    class zz;
      function void f(aa::T a);
      endfunction
    endclass
  end
endmodule
