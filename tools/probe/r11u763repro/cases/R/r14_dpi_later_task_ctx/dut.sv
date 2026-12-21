package p;
  function int rx(int a);
    return re_n(a + 1);
  endfunction
  import "DPI-C" function int re_n(int n);
endpackage
module top;
endmodule
