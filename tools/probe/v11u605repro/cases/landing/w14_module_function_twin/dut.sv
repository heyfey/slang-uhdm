package p;
  int v;
endpackage
module top;
  import p::*;
  function int f(int v);
    int x;
    x = 0;
    if (v == 1) x = 1; else begin while (v > x) x = x + 1; end
    return x;
  endfunction
endmodule
