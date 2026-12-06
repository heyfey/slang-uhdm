package p;
  int v;
  function void f;
    input int c;
    int v;
    int x;
    int a[2];
    while (c == 1) begin
      if (v == 1) x = 1;
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
