package p;
  int v;
  function void f;
    input int c;
    int v;
    int x;
    int a[2];
    if (c == 1) x = 0; else begin
      if (v == 1) x = 1;
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
