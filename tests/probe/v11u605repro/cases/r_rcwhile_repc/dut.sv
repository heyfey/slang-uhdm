package p;
  typedef struct packed { int m; } s_t;
  class C; function int get(); return 1; endfunction endclass
  function automatic int g(int y); return y; endfunction
  int cs;
  function int f(int cs, int c); int x; int a[2];
    while (c == 1) begin randcase 1: begin repeat (cs) x = x + 1; end endcase end
    return x;
  endfunction
endpackage
module top;
  import p::*;
endmodule
