package p;
  function int rc(int a);
    return a > 0 ? re_comp(a, 1) : 0;
  endfunction
  import "DPI-C" function int re_comp(int x, int y);
endpackage
module top;
  int r;
  initial r = p::rc(2);
endmodule
