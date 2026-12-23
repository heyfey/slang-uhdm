package p;
  function int rc(int a);
    return re_comp(a, 1);
  endfunction
  import "DPI-C" pure function int re_comp(int x, int y);
endpackage
module top;
  int r;
  initial r = p::rc(2);
endmodule
