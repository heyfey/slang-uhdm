package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    case (v) 1: x = 1; endcase
  endfunction
endpackage
module top;
  import p::*;
endmodule
