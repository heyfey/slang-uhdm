package p;
  int v;
  int w;
  class c;
    extern function int f(int v);
  endclass
  function int c::f(int v);
    int x;
    x = 0;
    if (v == 1) x = 1; else begin
      do x = x + 1; while (v > x);
    end
    return x;
  endfunction
endpackage
module top;
  import p::*;
endmodule
