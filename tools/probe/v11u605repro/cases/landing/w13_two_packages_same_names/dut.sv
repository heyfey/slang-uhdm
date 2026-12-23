package q;
  int v;
  function int f(int v);
    if (v == 1) return 1;
    return 0;
  endfunction
endpackage
package p;
  import q::*;
  int w;
  function int h(int v, int w);
    int x;
    x = 0;
    while (w > x) x = x + 1;
    if (v == f(w)) x = 0;
    return x;
  endfunction
endpackage
module top;
  import p::*;
endmodule
