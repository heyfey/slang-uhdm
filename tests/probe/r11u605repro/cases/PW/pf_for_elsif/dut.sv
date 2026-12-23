package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    for (int i = 0; i < c; i++) begin
      if (c == 2) x = 2; else if (v == 1) x = 1;
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
