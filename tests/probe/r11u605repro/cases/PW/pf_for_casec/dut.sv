package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    for (int i = 0; i < c; i++) begin
      case (v) 1: x = 1; endcase
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
