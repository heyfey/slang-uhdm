package p;
  int v;
  class k;
    extern function void f(int v, int c);
  endclass
  function void k::f(int v, int c);
    int x;
    int a[2];
    while (c == 1) begin
      do x = 1; while (v == 1);
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
