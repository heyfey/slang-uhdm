package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic int c (int x); begin x = x + 1; return f(x); end endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
