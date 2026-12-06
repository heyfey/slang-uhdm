package p;
  int v;
  int w;
  function int g(int w);
    if (w == 1) return 1;
    return 0;
  endfunction
  function int f(int v);
    int x;
    x = 0;
    if (g(v) == 1) x = 1;
    while (g(v + x) == 0 && x < 3) x = x + 1;
    return x;
  endfunction
endpackage
module top;
  import p::*;
endmodule
