package p;
  function int rc(int a);
    return re_comp(a, 1) + sv_comp(a, 2);
  endfunction
  function int sv_comp(int x, int y);
  endfunction
  import "DPI-C" function int re_comp(int x, int y);
endpackage
module top;
  int r;
  initial r = p::rc(2);
endmodule
