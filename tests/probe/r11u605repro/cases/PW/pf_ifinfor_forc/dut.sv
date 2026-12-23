package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    for (int i = 0; i < c; i++) begin
      if (c == 1) begin
      for (int i = 0; i < v; i++) x = 1;
    end
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
