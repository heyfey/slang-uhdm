package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  int g_v;
  function automatic void c (int x); g_v = f(x); return; endfunction
endpackage
module top(input int a, output int z);
  initial p::c(1);
  assign z = a;
endmodule
