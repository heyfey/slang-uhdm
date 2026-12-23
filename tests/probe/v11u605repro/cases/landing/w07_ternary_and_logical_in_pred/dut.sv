package p;
  int v;
  int w;
  function int f(int v, int w);
    int x;
    x = 0;
    if ((v > 1) && (w < 2 || v == w)) x = 1;
    while ((v > x ? v : w) > x) x = x + 1;
    return x;
  endfunction
endpackage
module top;
  import p::*;
endmodule
