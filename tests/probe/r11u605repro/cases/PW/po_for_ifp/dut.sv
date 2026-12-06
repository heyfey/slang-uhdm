package p;
  int v;
  class k;
    extern function void f(int v, int c);
  endclass
  function void k::f(int v, int c);
    int x;
    int a[2];
    for (int i = 0; i < c; i++) begin
      if (v == 1) x = 1;
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
