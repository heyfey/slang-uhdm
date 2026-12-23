package p;
  class k;
    extern function int rc(int a);
  endclass
  function int k::rc(int a);
    return re_comp(a, 1);
  endfunction
  import "DPI-C" function int re_comp(int x, int y);
endpackage
module top;
  p::k o;
  initial o = new;
endmodule
