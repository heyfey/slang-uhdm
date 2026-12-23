package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    repeat (c) begin
      do x = 1; while (v == 1);
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
