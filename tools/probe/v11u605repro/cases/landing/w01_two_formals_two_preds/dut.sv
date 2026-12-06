package p;
  int v;
  int w;
  function void f(int v, int w);
    int x;
    if (v == 1) begin
      while (w > 0) begin x = x + 1; w = w - 1; end
    end else if (w == 2) x = v;
  endfunction
endpackage
module top;
  import p::*;
endmodule
