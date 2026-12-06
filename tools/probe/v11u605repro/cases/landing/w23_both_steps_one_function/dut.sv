package p;
  int v;
  function int f(int v);
    int y;
    int x[$];
    y = 0;
    if (v == 1) y = x.size; else begin
      while (v > y) y = y + x.size + 1;
    end
    return y;
  endfunction
endpackage
package t;
  import p::*;
endpackage
module top;
  import t::*;
endmodule
