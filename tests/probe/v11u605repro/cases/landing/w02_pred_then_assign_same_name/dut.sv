package p;
  int v;
  int w;
  function int f(int v);
    int x;
    x = v;
    if (v > 2) x = v + 1;
    while (v < 4) v = v + 1;
    return x + v;
  endfunction
endpackage
module top;
  import p::*;
endmodule
