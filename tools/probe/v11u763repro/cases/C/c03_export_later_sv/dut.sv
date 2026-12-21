package p;
  export "DPI-C" function re_comp;
  function int rc(int a);
    return re_comp(a, 1);
  endfunction
  function int re_comp(int x, int y);
  endfunction
endpackage
module top;
  int r;
  initial r = p::rc(2);
endmodule
