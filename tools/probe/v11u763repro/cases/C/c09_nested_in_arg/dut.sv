package p;
  function int g(int v);
    return v;
  endfunction
  function int rc(int a);
    return g(re_comp(a, 1));
  endfunction
  import "DPI-C" function int re_comp(int x, int y);
endpackage
module top;
  int r;
  initial r = p::rc(2);
endmodule
