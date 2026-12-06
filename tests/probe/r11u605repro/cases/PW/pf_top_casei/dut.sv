package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    case (c) v: x = 1; endcase
  endfunction
endpackage
module top;
  import p::*;
endmodule
