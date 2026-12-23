package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    repeat (c) begin
      while (v == 1) x = 1;
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
