package p;
  typedef struct packed { int m; } s_t;
  class C; function int get(); return 1; endfunction endclass
  function automatic int g(int y); return y; endfunction
  int cs;
  task t(input int cs, input int c); int x; int a[2];
    @(cs) x = 1;
  endtask
endpackage
module top;
  import p::*;
endmodule
