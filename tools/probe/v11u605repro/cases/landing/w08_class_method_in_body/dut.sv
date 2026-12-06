package p;
  int v;
  int w;
  class c;
    function int f(int v);
      int x;
      x = 0;
      if (v == 1) x = 1; else if (v == 2) x = 2;
      while (v > x) x = x + 1;
      return x;
    endfunction
  endclass
endpackage
module top;
  import p::*;
endmodule
