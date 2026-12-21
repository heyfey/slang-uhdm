package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic int c (int x); int t; t = f(x); return t; endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
