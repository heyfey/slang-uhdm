package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic logic c (int x); return x[f(x)]; endfunction
endpackage
module top; logic r; initial r = p::c(1); endmodule
