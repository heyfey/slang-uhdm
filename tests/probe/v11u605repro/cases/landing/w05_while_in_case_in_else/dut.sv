package p;
  int v;
  int w;
  function int f(int v, int c);
    int x;
    x = 0;
    if (c == 0) x = 1; else begin
      case (c)
        1: while (v > x) x = x + 1;
        default: if (v == 2) x = 2;
      endcase
    end
    return x;
  endfunction
endpackage
module top;
  import p::*;
endmodule
