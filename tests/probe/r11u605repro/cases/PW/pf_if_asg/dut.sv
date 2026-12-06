package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    if (c == 1) begin
      x = v;
    end else x = 0;
  endfunction
endpackage
module top;
  import p::*;
endmodule
