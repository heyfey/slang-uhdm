package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module top import p::*; (input int a, output int z);
  int r;
  initial r = c(1);
  assign z = a;
endmodule
