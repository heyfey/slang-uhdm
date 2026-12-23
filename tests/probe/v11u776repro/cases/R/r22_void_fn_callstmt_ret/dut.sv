package p;
  int g_v;
  function automatic void f (int x, int y = 3); g_v = x + y; endfunction
  function automatic void c (int x); f(x); return; endfunction
endpackage
module top(input int a, output int z);
  initial p::c(1);
  assign z = a;
endmodule
