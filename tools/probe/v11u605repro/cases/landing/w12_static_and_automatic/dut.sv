package p;
  int v;
  int w;
  function automatic int fa(int v);
    int x = 0;
    while (v > x) x++;
    return x;
  endfunction
  function static int fs(int v);
    int x;
    x = 0;
    if (v > x) x = v;
    return x;
  endfunction
endpackage
module top;
  import p::*;
endmodule
