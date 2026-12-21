package p;
  class k;
    function int rc(int a);
      return re_comp(a, 1);
    endfunction
  endclass
  import "DPI-C" function int re_comp(int x, int y);
endpackage
module top;
  p::k o;
  initial o = new;
endmodule
