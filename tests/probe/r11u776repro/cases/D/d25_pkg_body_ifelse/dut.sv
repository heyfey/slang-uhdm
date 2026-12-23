package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic int c (int x); if (x > 0) return f(x); else return 0; endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
