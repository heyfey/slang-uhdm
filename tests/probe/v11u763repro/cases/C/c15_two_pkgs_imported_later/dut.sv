package q;
  import "DPI-C" function int re_comp(int x, int y);
endpackage
package p;
  import q::*;
  function int rc(int a);
    return re_comp(a, 1);
  endfunction
endpackage
module top;
  int r;
  initial r = p::rc(2);
endmodule
