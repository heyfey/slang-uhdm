package p;
  function int rc(int a);
    return re_comp(a);
  endfunction
  import "DPI-C" function int re_comp(int x, int y = 4);
endpackage
module top;
  int r;
  initial r = p::rc(2);
endmodule
