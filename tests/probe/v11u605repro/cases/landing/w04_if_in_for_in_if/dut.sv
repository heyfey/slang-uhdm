package p;
  int v;
  int w;
  function int f(int v);
    int x;
    x = 0;
    if (x == 0) begin
      for (int i = 0; i < 3; i++) begin
        if (v == i) x = 1;
      end
    end
    return x;
  endfunction
endpackage
module top;
  import p::*;
endmodule
