package p;
  int v;
  function void f;
    input int c;
    int v;
    int x;
    int a[2];
    for (int i = 0; i < c; i++) begin
      do x = 1; while (v == 1);
    end
  endfunction
endpackage
module top;
  import p::*;
endmodule
