package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    do begin
      for (int i = 0; i < v; i++) x = 1;
    end while (c == 1);
  endfunction
endpackage
module top;
  import p::*;
endmodule
