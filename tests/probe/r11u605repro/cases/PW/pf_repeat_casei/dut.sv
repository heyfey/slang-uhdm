package p;
  int v;
  function void f(int v, int c);
    int x;
    int a[2];
    repeat (c) begin
      case (c) v: x = 1; endcase
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
