package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    if (c == 1) begin
      while (v == 1) x = 1;
    end else x = 0;
  endfunction
endpackage
module top;
  import p::*;
endmodule
