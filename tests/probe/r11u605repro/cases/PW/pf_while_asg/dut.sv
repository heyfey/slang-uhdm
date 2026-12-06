package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    while (c == 1) begin
      x = v;
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
