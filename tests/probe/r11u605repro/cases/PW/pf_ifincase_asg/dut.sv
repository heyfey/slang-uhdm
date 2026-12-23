package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    case (c)
      1: begin
      if (c == 1) begin
      x = v;
    end
    end
    endcase
  endfunction
endpackage
module top;
  import p::*;
endmodule
