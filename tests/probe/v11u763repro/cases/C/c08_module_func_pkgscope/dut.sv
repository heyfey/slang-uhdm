package p;
  import "DPI-C" function int re_comp(int x, int y);
endpackage
module top;
  function automatic int rc(int a);
    return p::re_comp(a, 1);
  endfunction
  int r;
  initial r = rc(2);
endmodule
