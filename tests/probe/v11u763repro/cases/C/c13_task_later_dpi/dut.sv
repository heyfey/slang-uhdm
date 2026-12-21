package p;
  task automatic rt(output int r, input int a);
    r = re_comp(a, 1);
  endtask
  function int rc(int a);
    return re_comp(a, 1);
  endfunction
  import "DPI-C" function int re_comp(int x, int y);
endpackage
module top;
  int r;
  initial p::rt(r, 2);
endmodule
