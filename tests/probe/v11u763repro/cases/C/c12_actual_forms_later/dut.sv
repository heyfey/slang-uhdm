package p;
  function int rc(logic [7:0] a);
    return re_comp(a[3:0], {a[1], a[0]}, 8'hff, a + 1);
  endfunction
  import "DPI-C" function int re_comp(bit [3:0] x, bit [1:0] y, byte z, int w);
endpackage
module top;
  int r;
  initial r = p::rc(2);
endmodule
